Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652BE606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33Zba1qB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYUREPh8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lKiHH+Yf0z894le7CeUbaAex8WcVnNpzV7FnxvCv9+8=; b=33Zba1qBZShaqOZtv5Ueon0T7A
	zX6rW8Lpj9mFLV1Ieg3DWWIJ3pseuPsQvdCvq321xBCyKrFREj0SDEz+PlwMmcl7VENm15oZ0E8a3
	8MPoHMiPbdRBZW3cEvp9KkvfLarSroeuUSfQm48NTVOUVMZCNcCibclTIzWqCml9DJce5fGt4GH5N
	hAlXt0tdQLSS1wQbjAKseFIhU+3KeC+c1WaBldzELOYHW8FybHvlCH/fruLvnvq3ELjhM49fq18pF
	ZiVj5kG0rq27IqYu8yg8jQJCACs+1jhPjFA1Hb4bnGjEgvmr29ZHCJBQhZfUmfEEWJaIDYedsJqNA
	ZyD3JQSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTNa-00000009Bih-0iq8;
	Tue, 01 Dec 2026 19:19:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTNV-00000009Bfm-0LHo;
	Tue, 01 Dec 2026 19:19:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCCDF4164B;
	Tue,  1 Dec 2026 19:19:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152740;
	b=mO96IdqCJSZIT7jGRtQPilFViiNHelc+MXsLHzHnWyWXuRaG2INcxKvQ4jWPzZgADWQy
	 Fy7gwlTtZPjlVyPAuuSVBn+3VEOrxMq7+pAkKDP4x/KNQfm2PQDBb1QxpaJiPrTYaOXnQ
	 sBUSrwUYUPOoXmJm0+FZix5QZSbLYMsRHMu8TurFmbdWGy7vLciN1PGeZy6JjHIA8xDiM
	 1pheiSb2BmAZ/2SfaURcBC0K0X2bBzVNgto1zG5vqFtzL/Rao3OaS8fhjgW6tZV7zxgSN
	 a9s+FhsFPVAfCvQhLm2EFsNK+87h+6ITURXIPnOqwyGMBNX7FyAX4//YdfmpnalW2Vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lKiHH+Yf0z894le7CeUbaAex8WcVnNpzV7FnxvCv9+8=;
	b=D8m8zG1h7/ed3qduAVHj2Y2uS65E6twJaJ3DwF3MxfpGb/tZ5G8RRKIlUM8ocG0VqmEi
	 EzL8TZhm9O5QLvYZ4J2E0vwCmlvtSx07p8S/pK8T9A3wKHcGW3fILmNSTIwVjFM0fwEJf
	 JBEkx+D1TtUZRLPeFcmyQDyDHVrnwF2stC7Ik+7Iub7N8cXojpkvG6g6ksKGbvhzwh6mv
	 QGfnAaKJHyiQ+zhONN3mFzt0fA6P0Lfd/hT5Rz7rsTUS5FZ4f8kXlTk7iQwR43DRe0ihT
	 uA0C+LHdK82ZWti4JdhpSaTjxatHi5SC/fw/GCx8gzEL7nRVbq8uidXfhSyilarr2RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC99B1F00929;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152740;
	bh=lKiHH+Yf0z894le7CeUbaAex8WcVnNpzV7FnxvCv9+8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dYUREPh8Ul5E5HO+wgptNbEni/vY2LFhXeD5/ZPqQiudYi0Ae2m0pLNTSucbec2u2
	 tKSPmBtqWyGCSPD/0Vr3P2+ByaqbLfNHqv6sXzDasgfv/kvWXDWKbmXPzSFGTo6I+8
	 fEfOV+CprWLyM8YBjvGpnfDPI6Fh9ao5fLL0UZIKar+Nu+c02vZfkBiKmx2wjhCJ1J
	 fyHMEEz2l8NF98gPkS5n0ZLqMd0+l+KCZ+ZBY1G9L95ZbMX3pSuEZwrORgpvJ5/GQ4
	 55XuLZG96QZaB72TDSjDGmoqyZXDRlwtb4pIQxYfPorvqhsS8XInlg706h5yOtchtX
	 7l5kz1QB56vOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 129AE4EFB5;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:17:52 +0400
Subject: [PATCH 2/2] serial: uartlite: Undo clock and runtime PM setup on
 probe failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-tty1-v1-2-731a5142143c@mbzuai.ac.ae>
References: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Amit Singh Tomar <amittomer25@gmail.com>, 
 Peter Korsgaard <jacmet@sunsite.dk>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152730; l=1505;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=il1JU13uXy1vUPLh32L9ZKbTzqXyF4LjMeGxZVV9cHo=;
 b=bPJVms0LpLUmZQIHwsxY1d9BjXkMy9ZdJ1pMZd2DN4McIkoWbmT5mA7xbpmnocqfFkjbFSLv8
 7znyBV3ZuHSBKXuKxL104WY3ZoNyO6VSMGWHQtNN/NPJ86QeYpwDRZg
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ulite_probe() enables the clock with clk_prepare_enable() and enables
runtime PM before it calls ulite_assign(). If ulite_assign() fails,
for example because the port number is not below ULITE_NR_UARTS, probe
only drops its usage count and returns the error. The clock is left
prepared and enabled and runtime PM is left enabled. A later probe of
the same device then calls pm_runtime_enable() again and gets the
"Unbalanced pm_runtime_enable!" warning.

When ulite_assign() fails, disable runtime PM, drop the usage count
without idling the device and disable and unprepare the clock.

Fixes: 14288befeb57 ("tty: serial: uartlite: Add clock adaptation")
Fixes: 5bbe10a6942d ("tty: serial: uartlite: Add runtime pm support")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/uartlite.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/tty/serial/uartlite.c b/drivers/tty/serial/uartlite.c
index b9a14dc2f2fd..d2dfdfde72a2 100644
--- a/drivers/tty/serial/uartlite.c
+++ b/drivers/tty/serial/uartlite.c
@@ -881,6 +881,13 @@ of_err:
 	pm_runtime_enable(&pdev->dev);
 
 	ret = ulite_assign(&pdev->dev, id, res->start, irq, pdata);
+	if (ret) {
+		pm_runtime_disable(&pdev->dev);
+		pm_runtime_set_suspended(&pdev->dev);
+		pm_runtime_put_noidle(&pdev->dev);
+		clk_disable_unprepare(pdata->clk);
+		return ret;
+	}
 
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_put_autosuspend(&pdev->dev);

-- 
Git-157)



