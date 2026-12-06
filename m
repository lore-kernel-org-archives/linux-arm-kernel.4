Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56260606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8IQBUHW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUlbO09j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=; b=x8IQBUHWGkyKhnMS5iWg2Z1i1O
	XNG4m7ATnfdy/ik+A76kaR57ZNQAFgrK7W/7uNt54Do8a8YDVs9xuDED4KDr3uN9MRaCJIs+gis3o
	MQRTznR4jeEQt/vwAVB68Z8OjlMLJBCm4/u16uQvhtn8AtuSZ4bxmq0Iz9s33L/WPKchaP6tVfLZF
	2BWI9M1tGz0ihnOuOBJv18nkFyLbOWh5n/4wgh0uwsKPrRXfZiR+woZfwsxRu6FlNShh2+1ZrG5f6
	zJFgrxB+Jj3C93PN1U5dOrCcJsnrGLMaLHBVazxDZdhD25v5Qi6APk0TpIOC4ZoKMAakj+u8kK+7I
	WFpFnh9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGLN-00000003ttw-12EN;
	Sun, 06 Dec 2026 17:48:13 +0000
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGLJ-00000003tsO-3hyB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:48:11 +0000
Received: by mail-oa1-x35.google.com with SMTP id 586e51a60fabf-483a66818edso1396203fac.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 09:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796579287; cv=none;
        d=google.com; s=arc-20260327;
        b=QxNaRLeOsi9OCdKHU3RFZ8NiSuSHczdRHF4OLzJA4ZR6BqPYmb33QgCCDgPGVNDqsw
         u3RZ9SipyB4a+IKMpN0s1kLYRq5i9tXAJg7QvNPxbun+z1BQ37dMHTBglj7tPl9XY7sm
         hvy/qLjiorPHmxHYvC3yibFK5R7C+NALgO4lkJ3aiMCkeKU7HJ/YPR1iCslvftZPQrXR
         dH72q5pPMopZwk0eJAmqmCUWBjIQrojm5WIziSRXzbcX/wA6ayIgxJ5QmlpIudSzDBnG
         8uytm2kkIhFGm/t/5IFsfhMz6HRMRwVSMCfeIhL7v4QqYVv/o1m8fAXiPPMKLdjNH01L
         XkIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        fh=Luz4N9xOBHTJjCY17RpEYWZ+DPPgL/rIeFGfU1zvRVM=;
        b=J9WLQV+FVuxN0NXVvr1D7JZ4QXdx820Xvc5+ZpG6EEzT5BjoLW4LkF7Al182bL/7UE
         pun0UfFvOLh/+8eftAmY3xhRewP5eaD6kIRPGaiTKThLtx2CoouzQshd49C+F0xnoTo1
         V/UxwZNDgUOGgYXkJvtWHF++ItxEnoNoJJ8K9EqG/xdiHmD/2IdGFqmGzUshmpBU/pth
         I672/UjHe7JDF+9kawSR0J3BZKnu7iaTt02r8Y1740v7IRMzpuDC7hztbtXnVk8jVbnr
         /5eLPPNGYVAGrFOxW3qLdAzEYu948qCRQ4ZLZkYCpgVszDd29uJchGCac0a3hmikcEl5
         sJyA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579287; x=1797184087; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=tUlbO09jv3y0notiPvBY0trqw3xApOy00D7apQCWjumMAJnPYB1ntLDDB7MqMzWlyZ
         MXNyvg16FYOXJU8ssRS1N1urc5laZEA9pUCKRvtsHIACKqYIdxt2yBkDesro8UYLyKAY
         YwAYGeLy3q7qjcUxMD/e35uJl8oujnDzBtPWLRy1GkCX/Kb/CT+kz/jf313BT3ZNH1Nk
         oOXJuhxs0WtXM9XaS2GFCeI/jxaIKAVdr8oZxMxLqtzCeRGNesuUgGejNhG195eR6P2D
         f7xUXtwM++BwjWbJg4X1VLGuCylp9bTATqLhrQ79AqaKLHatgGg5GHgNh/OzSrlci7TP
         aUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579287; x=1797184087;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=jP1QwdTKnXQr49mV/LUCv6rQoX3Lye5zQol7cWrG25wxYFdTBvq3r+k1XQ00cqo8WW
         aNbi3LD0Tm987aXeO/HlzhJZSIlxQIfZsagfLeocNwj71qPDnHDFOam9+DFMBzxdNpLA
         F6xMkLxUIJTl9NVfaTPpRea6pXhYcJZEW/QxfYV2g0SHIVtrvkTQh4vtLEI150fJzKOo
         UQRJ02mwqWww5Wh48Kep7yiwUKNfjRRHyounZcBrPJvdhoyPZE8M8/q6OaMOVaPlEBkp
         W8EBFOrDmRtx5sqsoJjUWl2kh6THX75XaYCzQ5v4YUEj0aYB/YH3pavd5L/6O8ZlBSsT
         JzNQ==
X-Forwarded-Encrypted: i=1; AL+hErE//KnbqMmhadCt9kSCub+/1zF98rCZS7EUUhwLl6m4rZPPLDh17ZTh+kB0DBIXHrCPxzK2hbQUdc5HvdhvllxC@lists.infradead.org
X-Gm-Message-State: APuU4Z/xPa7jqFsqhQ5zKaWPFlpGHnwKqGOOselRgJzOKYfun9asIWx/
	r9IghkshIHHyOB0IER8d1ObH2MWERSLDs8FBM1t537+yet4DktYfNSMPiKlJqko+f1397QFZ7rY
	TrQagctX76MfWSEnhfmH3jZvAxH4OGiU=
X-Gm-Gg: AZFdTZc8jXhIiY6tK70m62S212YaV2h7TSybZdo4OEMBarv9mrPlnlDYe2d2dLa/pIC
	hXb89BQRf/ISgOuZuPWShHiJInmBij8beVtCrO3/DFebLo/HRwUMyW2bcAldW77XoHEUk3PE5ut
	rofodV//cnPQ9Rm3L4mKwXY+dIZNAFSW8OnFwxE/fYP2R5ou0wAMXxvDP54WErYnjOw9xmLKEdn
	lZyVec1wLV3JuRCrQS8WWYp5g22L8HkgIncd8JHHhOOssUO9V+3GQPZ7+mlADpQyjXokZilLvMT
	S3dnjz3nBjW2G96j9UvMWELSS48wSaeMyMPUw5uoZ63wWH+bY9wO/cOiItDAsQhvYTxqK9lIkjL
	hqPWbgl+qpiShPWSaIeTSla3xo6h9TrUciM5D4YjguDZdtQgCJYkS0RBBzK6FOzKs0ndzqDAglg
	ajcdBjUQS0I4ihGQnSCgUC6GCAeg5B7Fo=
X-Received: by 2002:a05:6870:176f:b0:4e3:7cf0:5705 with SMTP id
 586e51a60fabf-4e3d73d445fmr6713377fac.35.1796579286891; Sun, 06 Dec 2026
 09:48:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com>
 <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com>
In-Reply-To: <20261206165727.71090-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 7 Dec 2026 01:47:28 +0800
X-Gm-Features: Aa3M54qOEFTrC3cz-QR1oeXoIw_TNXkAO6dZW3WBUwdGrH-DvqkqFguauJH4jpo
Message-ID: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
To: Wadim Mueller <wafgo01@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Linus Walleij <linusw@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_094809_940946_948AE5FF 
X-CRM114-Status: GOOD (  14.36  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wadim,

On Mon, 7 Dec 2026 at 00:57, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi William,
>
> On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> > This smp enable method was already added by Linus recently:
> > https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/
>
> Thanks, I missed this. I will drop my binding patch and rebase on
> Florian's soc/next.
>
> There is one difference on BCM47622: it has four cores and CFE wakes
> up all secondary cores together, and they all jump to the same address.
> Linus' code only supports CPU1, so with more cores I need the holding
> pen. In v2 I will send this as an extension on top of Linus' code, it
> keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
> should work like before.
There is already a patch for additional CPUs, see:
https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/

This patch can be dropped entirely.
> Linus, I hope this is ok for you, I will put you on Cc.
>
> Thanks,
> Wadim

Best regards,
Jie Feng

