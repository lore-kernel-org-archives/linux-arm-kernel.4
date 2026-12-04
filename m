Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB2D606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCsdEsZ9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlthSlLm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5786JSbMYykkoe9kWcjlS6yMEO7zFqvD+xJ5Rxrs/QM=; b=lCsdEsZ9hOpL0YnTsOfTFPPWCJ
	1ASngGPOH0JoLiHGaku1/f9t28ODKzgtHthyspVIok4JX0pI1RU5EcQH9XapOOtLAdiWtQ9eNenKO
	OEC/KS6nUaosdS7GpzBE6mQ/bbRVj66FgNyf3DeqSup7K+2lTwrlNbBD5pDsbRNqj5nw1UGS0b5S0
	IHONwqyQ+IVnd6DwQPz72aVF9kbRA1dEjJJWgycQ3NdwoXS0XevPrliKpw+cnlM3HUKQsxgnLKQ3O
	ufHMIFJC2hulnpRX73OAhlRLwA/96TlDIfQJDcsWIk9K2Gevnzp62UFpKKxYsbF5HiRpExbtOnLHa
	a+x8FAeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQJM-0000000HV6V-0ixU;
	Fri, 04 Dec 2026 10:14:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQJA-0000000HV3B-0x2A
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:14:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EEC562363;
	Fri,  4 Dec 2026 10:14:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7491F000CE;
	Fri,  4 Dec 2026 10:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379267;
	bh=5786JSbMYykkoe9kWcjlS6yMEO7zFqvD+xJ5Rxrs/QM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YlthSlLm7AcE6D+QhVCeq6D5n1zMhu73n4xidhwMhn2URg39PjIIqG/sw4TYDLFXA
	 2KD4kQAbfZZEBlv2GcjuS2Om1VQpIsB8TswGQD/PmEDH/XMla3QboJi4PNjBMr4Enj
	 OALPsC92URj/EBVbg+swOq3oynNKZ58GsPdnYbwMnxxxbyq3s6InM1z1tefhW6hcf8
	 b1ALDFisH0XIVhZL3A4y1CdlnhBAIsOKHTCdGFIk3EoGTrwIvaQ8zdXXWuwJAX08an
	 EmN0VjdUKDHoil1C/L/ZSJLfJ0GSjPiTMtr+YBz33hNis21YSFjCo7TRhO1KNxMKmu
	 c0xMu2qa1Yq5Q==
Subject: Re: [PATCH net 5/5] nfc: nfcmrvl: do not use devres for the reset GPIO
From: netdev-bot+sashiko@kernel.org
To: arina.kharlamova@mbzuai.ac.ae
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com, esben@geanix.com,
 david@ixit.cz, xujialu@vimux.org, linusw@kernel.org,
 bartosz.golaszewski@oss.qualcomm.com, bh74.an@samsung.com,
 niklas.soderlund@ragnatech.se, niklas.soderlund+renesas@ragnatech.se,
 andrew@lunn.ch, netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, oe-linux-nfc@lists.linux.dev
Date: Fri, 04 Dec 2026 10:14:25 +0000
Message-ID: <179637926576.3146.8123139661626716612@kernel.org>
In-Reply-To: <20261201-s2p-lpr-net-v1-5-6d9279b0f3f1@mbzuai.ac.ae>
References: <20261201-s2p-lpr-net-v1-5-6d9279b0f3f1@mbzuai.ac.ae>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says nfcmrvl_nci_uart_open() "runs every time
  the N_NCI line discipline is set".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch adds
  a new step to the same unsafe teardown window.
- [High] This problem wasn't introduced by this patch, but it is a TOCTOU
  race in the NCI UART core, and after this patch it can also leak the…

--

nfc: nfcmrvl: do not use devres for the reset GPIO

The patch moves the nfcmrvl reset GPIO request from the devres helpers
to the unmanaged gpiod_get_optional() and fwnode_gpiod_get(). The GPIO
is now released with gpiod_put() in nfcmrvl_nci_unregister_dev() and in
the error paths of nfcmrvl_nci_register_dev(). Later opens no longer
get -EBUSY when the tty device outlives the N_NCI line discipline.

> nfcmrvl_nci_uart_open() runs every time the N_NCI line discipline is
> set and passes the tty device to the code that requests the reset GPIO

[Severity: Low]
Is this description accurate? In net/nfc/nci/uart.c, the N_NCI ldisc
open hook nci_uart_tty_open() does not call the driver open callback.
It only does this and flushes the buffer:

    tty->disc_data = NULL;
    tty->receive_room = 65536;

nfcmrvl_nci_uart_open() is only reached through the NCIUARTSETDRIVER
ioctl:

nci_uart_tty_ioctl()
    case NCIUARTSETDRIVER:
        if (!nu)
            return nci_uart_set_driver(tty, (unsigned int)arg);

nci_uart_set_driver()
    ret = nu->ops.open(nu);

The matching close runs from nci_uart_tty_close(). So the cycle that
hits -EBUSY is: attach N_NCI, issue NCIUARTSETDRIVER, then detach.

The bug being fixed looks real. Could the commit message name the
NCIUARTSETDRIVER ioctl as the trigger instead of setting the ldisc?

> diff --git a/drivers/nfc/nfcmrvl/main.c b/drivers/nfc/nfcmrvl/main.c
> index 6efa832191172..0e2a7f8353b28 100644
> --- a/drivers/nfc/nfcmrvl/main.c
> +++ b/drivers/nfc/nfcmrvl/main.c

[ ... ]

> @@ -186,6 +189,8 @@ void nfcmrvl_nci_unregister_dev(struct nfcmrvl_private *priv)
>  
>  	nfcmrvl_fw_dnld_deinit(priv);
>  
> +	gpiod_put(priv->config.reset_gpio);
> +
>  	nci_free_device(ndev);
>  	kfree(priv);
>  }

[Severity: High]
This is a pre-existing issue, but the new gpiod_put() sits in the same
teardown window. Can fw_dnld_timeout() still be running when
nfcmrvl_nci_unregister_dev() puts the reset GPIO and frees priv?

nfcmrvl_nci_unregister_dev() never cancels priv->fw_dnld.timer
synchronously. It only does this:

    if (priv->ndev->nfc_dev->fw_download_in_progress)
        nfcmrvl_fw_dnld_abort(priv);

The timer handler runs in softirq context:

fw_dnld_timeout()
    fw_dnld_over(priv, -ETIMEDOUT)
        nfcmrvl_chip_halt(priv)
            gpiod_set_value(priv->config.reset_gpio, ...)
        nfc_fw_download_done(priv->ndev->nfc_dev, priv->fw_dnld.name, ...)
            dev->fw_download_in_progress = false;
            return nfc_genl_fw_download_done(dev, firmware_name, result);

nfc_fw_download_done() clears the flag before its last use of dev and
firmware_name. The unlocked check in unregister can therefore read false
and skip the abort while the handler is still running.

If the check reads true, fw_dnld_over() only waits when the timer is
pending:

    if (timer_pending(&priv->fw_dnld.timer))
        timer_delete_sync(&priv->fw_dnld.timer);

timer_pending() is false for a handler that is already running. Both
CPUs can then run fw_dnld_over() at the same time, and both can call
release_firmware() on priv->fw_dnld.fw.

In both cases unregister continues through these steps while the
handler may still be using priv->config.reset_gpio, priv->fw_dnld.name
and nfc_dev:

- nfcmrvl_fw_dnld_deinit(), which only destroys rx_wq
- gpiod_put()
- nci_free_device(), which frees nfc_dev
- kfree(priv)

With this patch, the handler can also drive a reset line that has
already been released and may have been requested again by the next
N_NCI instance.

One way to trigger this:

1. A user with CAP_NET_ADMIN starts NFC_CMD_FW_DOWNLOAD.
2. The chip does not answer, so fw_dnld_timeout() fires.
3. At the same time the tty is closed:
   nci_uart_tty_close()->nfcmrvl_nci_uart_close()->
   nfcmrvl_nci_unregister_dev()

Would an unconditional timer_delete_sync(&priv->fw_dnld.timer), or
timer_shutdown_sync(), before gpiod_put(), nci_free_device() and
kfree() close this window?

> diff --git a/drivers/nfc/nfcmrvl/uart.c b/drivers/nfc/nfcmrvl/uart.c
> index 9aedd168759c7..3023757ab976b 100644
> --- a/drivers/nfc/nfcmrvl/uart.c
> +++ b/drivers/nfc/nfcmrvl/uart.c

[ ... ]

> @@ -86,11 +85,11 @@ static int nfcmrvl_uart_parse_dt(struct device_node *node,
>  	pdata->flow_control = of_property_read_bool(matched_node, "flow-control");
>  	pdata->break_control = of_property_read_bool(matched_node, "break-control");
>  
> -	reset_gpio = devm_fwnode_gpiod_get_optional(dev,
> -						    of_fwnode_handle(matched_node),
> -						    "reset", GPIOD_OUT_HIGH,
> -						    "nfcmrvl_reset_n");
> -	if (IS_ERR(reset_gpio)) {
> +	reset_gpio = fwnode_gpiod_get(of_fwnode_handle(matched_node), "reset",
> +				      GPIOD_OUT_HIGH, "nfcmrvl_reset_n");

[Severity: High]
This isn't a bug introduced by this patch, but a race in the NCI UART
core can now leak this unmanaged descriptor for good. Can two
NCIUARTSETDRIVER ioctls issued at the same time on one tty both
register a device?

tty_ioctl() holds only an ldisc reference around ld->ops->ioctl(), not
the tty lock. nci_uart_tty_ioctl() checks tty->disc_data without a
lock. nci_uart_set_driver() only publishes it after the open callback
returns:

nci_uart_set_driver()
    ret = nu->ops.open(nu);
    ...
    tty->disc_data = nu;

That window covers all of nfcmrvl_nci_register_dev(). A possible
sequence:

Thread A: nfcmrvl_uart_parse_dt() gets the reset GPIO from
          fwnode_gpiod_get()
Thread B: fwnode_gpiod_get() returns -EBUSY, so it falls back to the
          module params
Both:     register an NCI/NFC device, take a module reference and
          store tty->disc_data (the last store wins)
Close:    nci_uart_tty_close() closes only the winning nu

Nothing releases the losing nu. Its nfcmrvl_private, its registered NFC
device and its module reference leak. If the loser was thread A, its
reset GPIO leaks too.

The leaked nu->tty also points at a tty that is freed after the final
close. If the leaked NFC device is later brought up,
nci_uart_send()->nci_uart_write_work() would dereference it.

Before this patch, the devres GPIO was at least released when the tty
device went away. Now the loser's descriptor is never put. Every later
open of the port would then lose the reset line and the DT settings,
which is the symptom this patch sets out to fix.

> +	if (reset_gpio == ERR_PTR(-ENOENT)) {
> +		reset_gpio = NULL;
> +	} else if (IS_ERR(reset_gpio)) {
>  		of_node_put(matched_node);
>  		return PTR_ERR(reset_gpio);
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201-s2p-lpr-net-v1-0-6d9279b0f3f1%40mbzuai.ac.ae

