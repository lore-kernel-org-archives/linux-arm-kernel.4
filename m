Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0F2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 21:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z8XY/AnZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=LPpX/p88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4orgav1hA+u80x8oOLzcwKVCjj9rm7KK39rOUDZqung=; b=Z8XY/AnZwUHcdk
	sywrkZSshLjUx3qbMFuQjqLW0b5K9oS4lyCQV1VorsgVwb8x+VqVu5bjxTMQu6t2koiu/XfxlOjcE
	qFsgr5ohV2fVB/3P7atr1+wtGOgknkt/RP058JW5p8VKvBYyBziJbMfyVodDE2UxHEBGc5SQHUBII
	zMl8+dzM94SI/6Rp2s/aiIxw4pvaZtn4dZgVfk0pP5Ik3zCBS7IywQ5eB6+sdnSBMbNhvXAtHhnSd
	236Bv1wTxyZgSt1dOnEKEwEr7xcFmQpYMkhH6CfEz0rnca7e+IqXrbha9X6AgVgQd38I6yVwH+f7a
	4UsoRZ2y9HXk9dfY4Wbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrPd-00000005mTk-3vsk;
	Sun, 13 Dec 2026 21:47:22 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrPZ-00000005mTF-43il;
	Sun, 13 Dec 2026 21:47:19 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797198421; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=I42gsFfBqz/gBCZvMpujfABwKD7uzeGHv+AutHzZTP2Ukm+gtlkVJoYXo7OOcKpYZ4bX9qzwBR+gXY5HSIs/aQt5eGP+HwcQkJufDnPUMBs2ROLrWoOR+DT6ge4l0xFO3z6T3ax7gYikD/ANljRMWqB+GiGD3tQ1FUCmLZWP3wI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797198421; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4orgav1hA+u80x8oOLzcwKVCjj9rm7KK39rOUDZqung=; 
	b=dl8vRRAV+anHgXzFAsy54Q1gw8UMLvKQOtA8vlfGdxHLNhMffc+lMdgAt/oXkdAfOgUqoriAqpFpwmWkstrsiawVHIHwcTxKivGNC2EtheRX2pdTlGKQ5PCu1hXQE5cgXPMtht2gZaSjFkREeats2GW7Cus9Os6TnajyEcUG3KY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=LPpX/p88dToUENMp2+x2yBES+5FO9eeDNeJ1EqTFCrIStFK6ARxphkL8rcrper/1oWUg3oXSL8GSVDh8Hadb8EdL9WHQGw9EX1tBX2aQu7kaSsa3TmNk3Xx79ihx/HNvdeX+ggg9mP8CHYCcFjsawVXxrSKBFVI+spKT3bhnric=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=4orgav1hA+u80x8oOLzcwKVCjj9rm7KK39rOUDZqung=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179719841744373.66706331203636;
	Sun, 13 Dec 2026 22:46:57 +0100 (CET)
Date: Sun, 13 Dec 2026 21:46:56 +0000
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH] serial: meson: Restore the port after hibernation
Message-ID: <20261213-re-sashiko-meson-uart-pm-v1@iav.lv>
In-Reply-To: <sashiko-outbox-267213@kernel.org>
References: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv> <sashiko-outbox-267213@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_134718_317978_240DEDBC 
X-CRM114-Status: UNSURE (   5.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

1 (startup() before the line settings): the serial core uses the same
order on every open, uart_port_startup() calls startup() and then
uart_change_line_settings(), and startup() set TX_INT_EN before this
patch. Not changed here.

2 (clocks): pclk, xtal and baud stay enabled, as before. The kernel that
loads the image enables them when it probes the UART. Gating them in
suspend is a separate change.

3 (TX after a restore with no_console_suspend): right, the core skips
start_tx() there; queued bytes go out with the next write. Not changed
here.

4 (start_rx() on a closed console): right. v2 will touch AML_UART_MISC
and RX_INT_EN only for an initialized port, and reset the RX FIFO and
clear the error bits before enabling the interrupt.

5 (TX_EN): only startup() and the console setup write it, and nothing
clears it; it read 1 after every restore here. Not changed.

