// background.js

chrome.tabs.onUpdated.addListener(function (tabId, changeInfo, tab) {
  if (changeInfo.status === "complete") {
    const socialMediaDomains = ["facebook.com", "twitter.com", "instagram.com"];
    const url = new URL(tab.url);
    if (socialMediaDomains.some(domain => url.hostname.includes(domain))) {
      chrome.tabs.update(tabId, { url: "https://google.com" });
    }
  }
});
