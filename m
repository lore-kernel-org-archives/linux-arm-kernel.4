Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCF7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aO8822ly;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWVjLE3D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=; b=aO8822ly7H/y62
	O0s8fbljRDmS/hSnPlxJRs7HfPRLBN7iBh5zEXIiryxsFpuyLYWImmON+ybvGyIWDzRGbSnLujny4
	+a8SigJFEFI5db+ubqSVV23l6MaTfTWT0mPMnvsCq+DLNe+bQZ6JsCzQFPsqOISYmKCZBsv1vNIHz
	QNkFI1bxZpqIH5Q6udPqyLrWD9cOJQaVHr9mY4LjMtltBqK4IBpnzRxsDFTurpxJgDlgqq7F5HPMN
	Q4Ct7cPge4SZrdbppJayivec+GM3LP0Ehu5jPoMxMawfPfXO/k2ksxbN93No0N2o5CLp3+JlwP5hP
	/lryKsTQPxjVpF62IUxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNq-0000000EK8Y-1nOM;
	Thu, 10 Dec 2026 09:24:14 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNY-0000000EJmu-3z5P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:23:58 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-71ad099391dso819837eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894635; x=1797499435; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=DWVjLE3D3EuA6XP0+OKJWUpQ4zptVYdLbPJkER4ppES4vINnXcFJVkt4Gc/Ul9OfUC
         AqLY0BaJaY52dTYbPJhA8dHYRFpsGqBg3UEin2rx/S/z+pVTQimkT5i3C45bYzDo5XQt
         fhk9ZjtaBBO5YCzL39W3iAVEESbTcIGoTcR8C6zncEo4HQjvxkiYzS/LgypCElEKGMc4
         bXbVrZHuhdKRalh9YjvoxBwWyPn3wV6GSHyP6zblqlvQyppX61sh3qiI9cR26AAfDcu2
         maBjidA1TWgInItrLICpCTZJgxTn0dKO8AowOfNzKRhTFaCX2NsqGZDEUdNhUYTmEnOo
         wQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894635; x=1797499435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=alU5lE0VQpERpWCYrX/g8HDlMuTsVPPOEgZgKfw7fw9rVK6tczTuqKG+b/aNoUFuKL
         4MX4sFdYy46YtJERo0+OfZMmFQi8XxbVD4ncE7j8OW2vS51A9+ql0iVZuRSDyAs07A5d
         RJvZq5dExDSrW3RxPaIMmoeCPnK5buNBagRbDWOrEwJYI4x3I00GMoUMkkXSmrH+eTD4
         b4dd5u/9grs54ngFxFVAUno8kKT+4TKzE7qCQGZ2oILQfsegp0tA15tzdBptA7Q2E6Ox
         NSXkV4I9UpZOh3HorFOGEnJNI3q9DczlK9s0oxQgVp0HkU/7+pb1BhFDe1bkV3pUMBlk
         YJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErEMpIROCu7wYzIMqO03pP989F0Q81fFJoC6pSxRpiq6PLoaoMlIi32yPGQ2coBBjg+/27hGzioAp2Lybfc6GbE0@lists.infradead.org
X-Gm-Message-State: APuU4Z9j6r2GFmsKaPZa2mJIkw691uov+t0yYdt4A9j2Emlj4DErvpC+
	yvgc5UBoXI/Gn3wPy5pYIBQmcAvbu8LQ6Cf4fsnpu6QvgICwUrvjEd0s
X-Gm-Gg: AZFdTZclyIz4rlEqk377KGgmRVyYpDQBmHEGXmIipSArofmRiOp6+It+b5dr1PU7OWC
	kMdLUrTdrESJuhhiZ0k363uApliGIAPQSVAE2ThAgelTvJeqPrqeFqxDTJF0pi11h6grsUl4Lpq
	EY/1uqmwm2ktnYeASGTTBFmbOZHIVxBBqsk/q53Ga9qx9SOgdIi7P22DdXH2iIRA0lRT+0WQnDm
	aST4ykyqNRVcOgzZfGxdlVUgELzQFsja43W0z2aa41Pqpsj2SoroPddX3YqQjB9HYXafw7hWtCP
	C+db+OFffrM3SCu3j1jBcdT751MMDsJFR1KLLM3ZC7d2iUlBk/f3dtwk8J24pqgaYdY70x3qYPT
	jInTuB8NL3zssh1HrC2qii0AW3MDaxRA8Mr4VIel6AH0nLtd9J5goG5tLycRvVO8i/py/tjDOYb
	uSzZs7n5C2Ci1hTCtrQo1qCoo0NN9qLE5fzrGZtITnx208mz+ViVO2vMofAGt/eHK814m775BYd
	2bXzbEErUgoSBHVGDzpy8BPI3dRpW2g1GBqCMmpNUYX0cV2OSVCZhf/ykSZnBPOiqCj9NaA3TCa
	PmQer/TPk3a2CDhwCQwvV4blCRcppD+ls3aLVwtnq+9+KuBBxVGlGymaFivt6vlbHjDvpS/OD8E
	pVti7PzcwBgBeQsu4PyMr8FEnc02Co34nT3VF+3kSGo7Q/Fakn9hc+27rLsomxvAXlFWxwq1s72
	hTnqUeJ2z4gqEwflhfyVSmh8Uugs7NqnIWZArmqHqW71wc9mCLtvSx5pVu/9ho56mZy2jkK4cU9
	n0=
X-Received: by 2002:a05:6820:5709:10b0:71b:d1db:4af6 with SMTP id 006d021491bc7-71c29cacf87mr2766038eaf.83.1796894635704;
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:04 -0700
Subject: [PATCH v11 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-5-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012357_049545_0490B2AA 
X-CRM114-Status: GOOD (  13.62  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index cb882a388e02..15fd4647bb6f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0


