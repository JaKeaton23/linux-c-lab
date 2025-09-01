#include <stdio.h>
#include <string.h>

#define MAX_NAME 64
#define MAX_PHONE 32

static void trim_newline(char *s) { s[strcspn(s, "\n")] = 0; }

void add_contact(void) {
    char name[MAX_NAME];
    char phone[MAX_PHONE];

    int c; while ((c = getchar()) != '\n' && c != EOF) {} // clear stdin

    printf("Enter name: ");
    if (!fgets(name, sizeof(name), stdin)) { puts("Read error."); return; }
    trim_newline(name);

    printf("Enter phone: ");
    if (!fgets(phone, sizeof(phone), stdin)) { puts("Read error."); return; }
    trim_newline(phone);

    FILE *f = fopen("contacts.txt", "a");
    if (!f) { puts("Could not open contacts.txt for writing."); return; }
    fprintf(f, "%s,%s\n", name, phone);
    fclose(f);
    puts("Contact saved!");
}

void list_contacts(void) {
    FILE *f = fopen("contacts.txt", "r");
    if (!f) { puts("No contacts yet. (contacts.txt not found)"); return; }

    char line[256];
    puts("---- Contacts ----");
    while (fgets(line, sizeof(line), f)) {
        char *comma = strchr(line, ',');
        if (!comma) continue;
        *comma = '\0';
        char *name = line;
        char *phone = comma + 1;
        phone[strcspn(phone, "\n")] = 0;
        printf("Name: %s | Phone: %s\n", name, phone);
    }
    fclose(f);
}

int main(void) {
    int choice;
    printf("1) Add contact\n");
    printf("2) List contacts\n");
    printf("Choose: ");
    if (scanf("%d", &choice) != 1) { puts("Invalid choice."); return 1; }

    if (choice == 1) add_contact();
    else if (choice == 2) list_contacts();
    else puts("Invalid option.");

    return 0;
}
