Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2E4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+JLQ+zA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq9hLEzV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iZYaQZ9DWgfzoYnKn21muzRGpZEoIAG18tNWQ0k+Jak=; b=3+JLQ+zAnv1it8
	GLiqMnM/NedtRafjk9oyKfeZjBZLnWUOSU8ThZiecsZttr0J5QmB7A7NzvZLP6JyRMxWiRbcW4Dm/
	vtJ5lQPgcgraoEF1Wtyc+hqbmdzF4XlFeaWZP0n0WIA5soHrSeJ+Jek1L5Zz0L5qBlJqLRDwqjVFi
	1wK5VXhgIlAu6RwqMMlWFvH5mKzC2BwJZDAn5h/vd2p7qdCWh9kkOssH39NXPDFpw41VO/ZmvSM2L
	yMvzKJipoL4gmAm+FWRBbF69JP64J8CreS797YHAsI6IAFy3GTjrjwbpTp47mMr3BaeE9yNlfjtcw
	OvJiH1TeBcLFub18zkDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZy5m-00000002wMf-1PPD;
	Sat, 05 Dec 2026 22:18:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZy5l-00000002wMN-0NsG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:18:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3E8D4525F
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:18:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88DF81F00A10
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509131;
	bh=iZYaQZ9DWgfzoYnKn21muzRGpZEoIAG18tNWQ0k+Jak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dq9hLEzVBw+5stIIdaR71YIKl0OEaPc66HKGJlY12nBfNMFR8/NGH0pcAkaEEN+pf
	 HRRnRBI8twwwfn/JRAdKBa+FFKQyt2XWds+4f+xYYAXhp0AXXrJK+VQ4JiCIlSEHh8
	 tNa0Q7+CUD8pbAmWrrL2AIXtxvxLdZIqj3jdwucBdsaXrwSnIYRUy7mOLURab/6Kfa
	 FHTgTtI0osX2EMEyfeK/ydcpj48stEobcpGdO9L+/h0WumSISznfLjyoFPNiJcIjqd
	 3K0e0QqV7qJXG/4pyRpvy6WHju8ouhSCerGUfZMQturpT9p+jdbG4yAQKyF9bw9e0r
	 rTbm7049rLiGQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so136042e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:18:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRZgkYzAkiYcFOpldqXWIIk2Df4WYPIUp3tg5G4LAc9VJ1kJgafzeVbpsgR45C+SVhLHLnbkQ6YCzU43EAPLVV@lists.infradead.org
X-Gm-Message-State: AB4q+uGGxIV6m2Bkf05RgRpI7afdJz69pj0c2FwhgFG28M+JgJQ6JkFC
	PFdt+QrTAghaj12KfsjJ6SQmNt9Xpft9KF4yV4mkAuFwrwfUgt8fNxuEwj1Z8MLo/f3yAK8FsE8
	8CDKLEHLiUNaDodR+LCvu1vIMU/dehuw=
X-Received: by 2002:a05:6512:252a:b0:5c3:3af7:6d86 with SMTP id
 2adb3069b0e04-5c386166ab5mr1492804e87.11.1796509130352; Sat, 05 Dec 2026
 14:18:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127113329.390439-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261127113329.390439-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:18:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkHzzQ-KrVndGNSaKHkn8hUx10UALD5Pk5PPnSm31j1Gw@mail.gmail.com>
X-Gm-Features: Aa3M54qQ57_1R8PyVChQatvyvH-YZCyEnYwgYrqQM894R1STNahir1TZEobDZPE
Message-ID: <CAD++jLkHzzQ-KrVndGNSaKHkn8hUx10UALD5Pk5PPnSm31j1Gw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: bcm2835: Use managed GPIO chip registration
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: florian.fainelli@broadcom.com, rjui@broadcom.com, sbranden@broadcom.com, 
	nsaenz@kernel.org, bcm-kernel-feedback-list@broadcom.com, 
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 12:33=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Module removal releases the managed pinctrl context but leaves its
> GPIO chip registered. The chip and its IRQ callbacks can then reference
> freed storage.
>
> Manage GPIO registration so the chip is removed before its resources
> are released.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 4434f4c50345 ("pinctrl: bcm2835: Allow building driver as a module=
")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Patch applied!

Yours,
Linus Walleij

