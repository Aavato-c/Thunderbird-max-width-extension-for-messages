# Reading Width for Thunderbird

A Thunderbird MailExtension that centers displayed email messages and caps their width. The default is `60ch`; change it from the add-on's options page to any value from 30 to 120 characters.

Images and videos are scaled down to fit the reading width while preserving their aspect ratio.

## Package and install

Run `./package.sh` from the project directory. It creates `dist/thunderbird-reading-width.xpi`.

The generated XPI is unsigned. Release builds of Thunderbird require add-ons to be signed, so submit it to [AMO](https://addons.mozilla.org/developers/) and choose unlisted/self-distribution if you do not want to publish it. Install the signed XPI in Thunderbird from **Tools > Add-ons and Themes > gear menu > Install Add-on From File**.

## Permission

Thunderbird requires the `messagesModify` permission to register message-display scripts. This add-on uses that API only to apply local CSS and JavaScript to the displayed message; it does not edit or send message content.