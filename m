Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40CD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0RkizHi;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tJy9KcYN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xKBM2KgGE6f4XyBKbEknfPSJ5/xkH7/nAL27Y7eZROI=; b=w0RkizHiAZ5Low
	dBqnDZbUX9+B4v2FtKf3X3gmg6obzHcX761kZQbHr6VFhrOUfK5q5FAjTsGXb00CqUASbUXTFnADL
	wLNBzSmsDhPPOWFBxSnG8SyL79Xf5INss1NmJlonVVft1H8YksehwbCj2jDbGMJ+lyJH6l/cIHxJe
	U4Cf79hDSwQde30G8yNRMRd0E4qWKMqbA/YzOjgRNxV/kkODwlMql6am0ksx1qQzf7WXdmNn+99A1
	tyVEtrrzljKSBgPunC8J1NNV7QJJon3co7fouunf6oCpWFo7fqkSScSjmn+A00OlM6GD+hqg7s5gC
	SG2NQ1tQknA5M9jmHb2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoQl-0000000Dl0s-1ryj;
	Wed, 16 Dec 2026 12:48:27 +0000
Received: from out203-205-221-209.mail.qq.com ([203.205.221.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoQg-0000000Dkz6-10Be
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:48:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797425287; bh=xKBM2KgGE6f4XyBKbEknfPSJ5/xkH7/nAL27Y7eZROI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tJy9KcYNtNSFrM+XfQu0zSt/H8nBCnXyp/e9xvxzJjVh5CsBnXaYGrq2B5yYnZwXD
	 ZfhGzBm7iQJH5FQovUw7SetkVdgyVIsy1nGLGkdm26tTzimUGaqv5ShWzpGO6/yi8V
	 F+rIpbO8RpoVc1Lhz317Lw5+qNUcy3ql7vM0NhFs=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id BF992EC4; Wed, 16 Dec 2026 20:47:57 +0800
X-QQ-mid: xmsmtpt1797425277tmynyl6jx
Message-ID: <tencent_EBBAB7EA3A557808D5C3CBA1FDB56C9E460A@qq.com>
X-QQ-XMAILINFO: N713tC6a8Mgm6cPxdhTa+gHXLybM9Qtoz+KSIdxlZwMzB6DZ4L0v3rDcVsmTSh
	 xi4LR2QvAY4hjavevWGZ5eAqrt62pW64eie6dpbuX24J8tthGfqNTEQ5rTWdWppl5uCLT/G5JL06
	 Avw5aPmLeSXbvJzJlOJc+ISX0r9WR7U16BprtTP1zUcDDAz49j9dO6Fcu12EjvDOcbq5eaG/StMx
	 r3YapZkWYqweAwSRxdOv9mcS/7dhMKVhcp7GCEox4992BJ0hfoUDZJj3Wfx2D9Kf2s7dfYyP5/ma
	 sLrfdUyPiHUctmPgcbZZF0AGSvgtJLROuHNzd+J/ImXcsXlLrJVKUxlY1bxwdEbSDTPKnpf7UiWk
	 QxFelbZPWJjjG6a13j+AFGyPe/dgi5FsgX5wPDjNQEih/jiO9HochWJfbi4LelOtYhD0ImruB9Pf
	 IWFiTAEKjI0hic/yU5BxkxD2WpkZCYtjX1x+upiGPZM95FgQciJRUF1rJkSiAZcwPNtugwnC3Eah
	 dTPkUMmO/D5MMfz1IJ4llyPwgNSC2U1P3bcBhjI36OknuNVlz49nZuUa2j5joirFIYtyuugMpWbu
	 eD3/Y4JRlSUWxfHDDQY+cg2cKygs8GDb5158OIrqoJ7z0cipmqh560JqAY6nkMEyw32YFki4uxOP
	 Q5LaNtKDJL5p6ohIlj78PYjEuZnIl0FmlBGlP1QjexNnTkgahLa5B9a4x8dLfWcNBtMDeg6ji8PR
	 v4R2AGJuVzwyWElu7zROmekxNRfGSmaxR/8LW7d/w6umUC/MtbEoqQddjWbPd7+FQPqSl/sMCT3G
	 suEbGNHF3qDtr+vN9fl+QF+zgnumdKsYrLXKOjEqsrftH53+CEWcksvnrxLRUyAu0cfTQUoSgUWj
	 e48a/+0wgXhY4SB5ThBixZV3uWHrSgFQuZE1yweQ4huKtwhDcc1YD5MvkOQJzQNnXHRdGw8h1z0y
	 7J2VmlI5oqFKkc0IezuXPlJ01PV3IvzJtOE5Ty34h6fXVnKlFH8hBlYDQn7RVsGgM3iLCSZl9Ou3
	 2S84t+DuU+/rfSblrBMbXqVyZYHRyUDxZ/vCgtSNG+cn03mPRMwmnH4VPn99M=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jingyi Sun <1045704958@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pwm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing prescale factor
Date: Wed, 16 Dec 2026 20:47:56 +0800
X-OQ-MSGID: <20261216124756.1110-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213041123.29782-1-1045704958@qq.com>
References: <20261213041123.29782-1-1045704958@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_044822_605915_3177603E 
X-CRM114-Status: UNSURE (   6.48  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

Thanks for the review!

To be completely transparent: this was found by a cross-architecture
static analyzer we are developing for 32-bit vs 64-bit integer width
issues, followed by manual code inspection. I don't have access to
Broadcom iProc hardware to test larger changes to iproc_pwmc_apply().

Given that, I agree it's safer not to touch the other overflow/refactor
items without hardware to test. Please feel free to apply this minimal
fix and track the remaining issues on your todo list.

Best regards,
Jingyi


