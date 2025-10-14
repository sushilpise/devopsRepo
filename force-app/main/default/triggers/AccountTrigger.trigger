trigger AccountTrigger on Account (after insert) {
    system.debug('Inside Trigger');
}