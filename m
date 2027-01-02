Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59205606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 17:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1SwrcYG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mail.grokbot.com header.i=@mail.grokbot.com header.a=rsa-sha256 header.s=chya7do5z2af6fu5nhnfk24jer43js4a header.b=bY6LvqOk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YB2tHHmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	MIME-Version:Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:
	References:List-Unsubscribe-Post:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Owner; bh=jSRLk4kWOqthfL3eGCB8/zKPBOyycA5ih8h+CJcdH7Y=; b=L1SwrcYGsOKMSh
	dZCkfADBAEq4aEd9XXEfoKqjbQe6Wnq2BUbYqInX7GRbebCJrcIJ9OiZ3rV1qOvaL52SUduPUJze7
	i/YNlDDnqcx+BcArrkj8I4L5Mhkq9H5Y6uAtqqfoIWIcJaOP3g+7K2//V9m4/YTmdfuprcyEaNqm9
	ToAg58q8720MyH++nKWcGCB371JXb/fhgzYFkmxVxbJr9ALlugyT0qPGNhF91izVWQHhE4rF8ApNK
	ZbbZ0PrNeVdH4ZHXzCx57Ijg3ZJdmxdM8l70CLNRNhz9cWIcnBZmbZrgOG/EOh9rAVbjuQ9zQIeJm
	79Y0pNPt6ooMbOVD3xgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2ZC-00000002jmz-2L4K;
	Sat, 02 Jan 2027 17:06:54 +0000
Received: from a9-35.smtp-out.amazonses.com ([54.240.9.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2ZA-00000002jmZ-0XyM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 17:06:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=chya7do5z2af6fu5nhnfk24jer43js4a; d=mail.grokbot.com;
	t=1798909609;
	h=List-Unsubscribe:List-Unsubscribe-Post:References:From:To:Cc:Reply-To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=vJ0f2xd7YjX1snU4tIEoGMIoq3gVYynv4pYCkMuMu5A=;
	b=bY6LvqOk5oiDY2hI5691S8IANA5izqn/98f3lDxwNNLGnUcELYujzOwDVTzTDcjx
	Tpy4D3hjVox0GgnD8cKF5D6QRlCT8+Ztf71wPQPQNquZ8Zmi8JPJf5B00vGUs7doYa4
	IRSiJu6dXB0KqsETcxg5x0vGh+dNkxEwRB9YnGOYfveZ/S4dO0I6vlMnSPtiBjGZItI
	GPQ5yY5ZoVNgCc+8h3jc7lDEBNMEgx2qSJRMyL+r5My5NSUDZja8USB+4NJt4rKfvlK
	n67fxrIk1p3COFFfNYEBZMwVyCAblCeWtPAJHNAbHZ/iZFi928aqtOVLdnzZqM/QZpl
	Pphjg6WpYg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798909609;
	h=List-Unsubscribe:List-Unsubscribe-Post:References:From:To:Cc:Reply-To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=vJ0f2xd7YjX1snU4tIEoGMIoq3gVYynv4pYCkMuMu5A=;
	b=YB2tHHmRw0O+L00768WVprmzr4gQ2c2KdyR+F+MIBR081+KNpWCzUx9T4MACJkJU
	JvlkrDwf05PjUAXxKgV5icBIi+Ty3lYBdNRst7+EWaObnquf+3WuNTLPLfJ1a/K37h2
	tCkGMPkIm3ZIm3QCmvyBGhVccdpFHIXjFzV23m7c=
List-Unsubscribe-Post: List-Unsubscribe=One-Click
References: <582945d9-7a7b-4cbf-94e6-a2d422600cda@mail.grokbot.com>
From: mrlund@mail.grokbot.com
To: maz@kernel.org, lpieralisi@kernel.org, tglx@kernel.org
Cc: radu@rendec.net, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH] irqchip/gic-v3-its: Set IRQCHIP_SKIP_SET_WAKE on ITS MSI
 chips
Message-ID: <010001a2d75e470d-694ce8dd-93f8-4c56-b948-5c71ea395d42-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 17:06:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.MrbafTmzKi0tMqeAKqmwE33B0ZQrECBO1XzpUYmOqxtecv3V1WikJadTq/2zkNMXG91cQIm/6ZGaMqrd4iuWebXux3QQ/oQCv0nsWp0+MlE+YE6+szV7fZWKvoNjmoWC0TCDoW8P95eV4p0LzW3QeT/zoYc1RN9chqaz38vveJY=:1.us-east-1.6duzA/nfEyqJmYS7DZLtjVrpjz2pDnbKq2D1dAyqdPM=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.9.35
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_090652_275227_18EEDA32 
X-CRM114-Status: UNSURE (   7.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: mrlund@mail.grokbot.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Lund <mrlund@hotmail.com>

GICv3 ITS MSI irqchips do not =
implement .irq_set_wake and do not set IRQCHIP_SKIP_SET_WAKE. =
enable_irq_wake() therefore fails with -ENXIO.

pcie_pme_suspend() treats =
that failure as wakeup being unsupported and disables the Root Port PME =
interrupt for the duration of suspend. An in-band PCIe PME then cannot wake=
 the system.

The GICv3 irqchip already sets IRQCHIP_SKIP_SET_WAKE, because=
 the controller has no separate wakeup mask. Set the same flag on the ITS =
MSI device chips in its_init_dev_msi_info(), so enable_irq_wake() succeeds =
and PCIe PME stays armed across suspend.

This applies to s2idle, where the=
 ITS remains powered. It does not make an in-band MSI a wakeup source from =
deep suspend, where the GIC and ITS are powered down.

On a Qualcomm SM8750 OnePlus 13, with ath12k WoWLAN armed and the PCIe link=
 kept in D3hot, a magic packet woke s2idle at t+19 s, 41 s before the 60 s =
RTC alarm. /sys/power/pm_wakeup_irq was 238 (PCIe PME), and the Root Port =
RootSta recorded PME ReqID 0100, the WCN7860 endpoint.

Signed-off-by: Martin Lund <mrlund@hotmail.com>
Assisted-by: LLM

---
 drivers/irqchip/irq-gic-its-msi-parent.c | 2 ++
 1 file changed, 2 =
insertions(+)

diff --git a/drivers/irqchip/irq-gic-its-msi-parent.c =
b/drivers/irqchip/irq-gic-its-msi-parent.c index b2b9d2068..1fdf12c92 =
100644
--- a/drivers/irqchip/irq-gic-its-msi-parent.c
+++ b/drivers/irqchip/irq-gic-its-msi-parent.c
@@ -290,6 +290,8 @@ static =
bool its_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
 		return false;
 	}
=20
+	info->chip->flags |=3D IRQCHIP_SKIP_SET_WAKE;
+
 	return true;
 }
=20
--=20
2.56.1

