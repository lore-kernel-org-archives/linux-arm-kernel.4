Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC51606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 13:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbQIrqxU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVzacVFu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YhwOZut4I6ezWSOigKNpgb/dp5is9AuqkpVCLXj5p4o=; b=hbQIrqxUEILSA8
	aaLz02C8CASfX/bYPqzbHubOtUD0HN6UwgRYliEnvh+yc3FITqO8Qv9Zb2Dh5u2TQGq4Cjr492sg/
	/7orq9RIKZ7WAbVcDPrP1C9waImb/PV5206Bb5A78YGitpFHirLJjUFEQiIjN0y3vjLHZ01JkYS16
	T7g31WsUNWjrwgk9AbwjbLJvAJXVpzAQZC5kpgGHsFPx3VpKGqPWhZrlbimz4VTs9UGYqKp/fb+KA
	zVnyNsnHOxvd9GAjqVyPPs1qyxnARiTxGeXKFLTfNfVdMk2YgHh0pOpdJeziupCP52kdB858L8ngb
	KiYq9RBPThu/pXP99Z4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzHM-00000002Z5p-3xYo;
	Sat, 02 Jan 2027 13:36:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzHK-00000002Z5b-3Kc7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 13:36:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE01A60F9E;
	Sat,  2 Jan 2027 13:36:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AD31F000C4;
	Sat,  2 Jan 2027 13:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896973;
	bh=YhwOZut4I6ezWSOigKNpgb/dp5is9AuqkpVCLXj5p4o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WVzacVFu6Yiiaw7nccvIHPvP5eOzLg5PblAkLLTcU0VUwL4jrAzCp0KfxnNUD+kve
	 hR7JTsaiywfscJs3GCPvSjIkMIcvFhCrd4k7sMSQXuxC81SqRYA1rlPuzz2Zih/5rZ
	 uJ4n2qK1c38MN1w5fBwFz3r6kuWDo5LC1v5apJYfrsi16yly/W3o4UtbQ/0uKMMs7c
	 cH4mpvjHgMW+qx2/AjNaTgWalJfW5zyvWLIlHOVnxTkZdKW1xpqaMpsiaKZitXlA2F
	 2cnnD38+cMbxR/CVlNgY0CtsnY+CuFPGyGTLK1x4mR9czE69S9UXTlULNsNajsKgxW
	 V7e+wQBeTW9/g==
Message-ID: <4120bb28-3eed-4cf1-8947-d8bbf07c855b@kernel.org>
Date: Sat, 2 Jan 2027 14:36:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] Bluetooth: hci_bcm4377: add ack mechanism for
 sleeping
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-bluetooth@vger.kernel.org
References: <20270102103644.350119-1-anisse@astier.eu>
 <20270102103644.350119-3-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20270102103644.350119-3-anisse@astier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02.01.27 11:36, Anisse Astier wrote:
> This fixes a race on wakeup, which is easier to reproduce when using
> deeper PCIe ASPM powersave. Its symptom is that bluetooth becomes
> unfunctionnal after a resume (until next suspend), and the following
> message in dmesg:
> 
>    Bluetooth: hci0: command 0x0c01 tx timeout
>    Bluetooth: hci0: Opcode 0x0c01 failed: -110
> 
> The observed race seems to be the following: in bcm4377_resume,
> UNQUIESCE is written to bar0 SLEEP_CONTROL, then we get a call tree of:
> hci_resume_dev() > hci_resume_sync() > hci_set_event_mask_sync() -> ...
> post work, then workqueue thread continues
> ... -> bcm4377_hci_send_frame() -> bcm4377_enqueue()
> and the latter writes AWAKE to the same bar0 SLEEP_CONTROL register, a
> few us later. Adding an msleep works around the race.
> 
> After some debugging on the unused peripheral info, a field seems to be
> used to signal the readiness/sleep status of the device.
> 
> An IRQ is also sent when this happen. Use this field to synchronize
> resume and suspend device sleep status, which fixes the race.
> 
> Using the debugging present in this commit, interrupts can be observed,
> but no sleep_status change while: (dis)connecting headphones, playing
> audio over bluetooth, sending play/pause commands, turning `bluetoothctl
> power` off/on and BLE scanning. It reinforces the diagnosis that this
> field is for {,UN}QUIESCE command synchronization.
> 
> Tested on J293 laptop / BCM4378 hardware.
> 
> Signed-off-by: Anisse Astier <anisse@astier.eu>
> ---
>   drivers/bluetooth/hci_bcm4377.c | 68 ++++++++++++++++++++++++++-------
>   1 file changed, 55 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
> index 6a7d117cf23e..7d9c07765fec 100644
> --- a/drivers/bluetooth/hci_bcm4377.c
> +++ b/drivers/bluetooth/hci_bcm4377.c
> @@ -36,6 +36,7 @@ enum bcm4377_chip {
>   
>   #define BCM4377_TIMEOUT msecs_to_jiffies(1000)
>   #define BCM4377_BOOT_TIMEOUT msecs_to_jiffies(5000)
> +#define BCM4377_SLEEP_TIMEOUT msecs_to_jiffies(200)

Are the 200 msec an educated guess here? IIRC we had to increase the 
other timeouts for some of the hardware variants compared to M1 because 
that chip's firmware seems to be much faster for some reason.
Might be good to test this on the four(?) generations the driver 
supports and/or bump the timeout a bit just to be sure.

Either way,

Reviewed-by: Sven Peter <sven@kernel.org>



Sven

