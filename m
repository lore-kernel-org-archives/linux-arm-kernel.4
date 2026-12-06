Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7392606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wKhlC0V4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBgkHkMN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=; b=wKhlC0V49PUxqw
	UnXAMBQJP3HmZjP41BYNgQoNjlSLz3xDD90nMxNQP8F+Psytz+MYyXqfcggc2/S6AN6edZb2q650z
	nKMJS58eQDDeFjZSBn1E/UpYAmKrLolNZNO9oHPv9fz/8XIKstLzeMP0Xd9Yg9LZkM+p/czGBm5nI
	kE7KKBVdLD+c07a05ZxFZjQr2iyvPhOxXLqlIxzuNi/KKUa6wTYpolurZbHIg4UMNf2RDq+jZG3E9
	9H/8EqEia8i6lccc7OG4YWUZZ2/jlVY7dVyyktOQ0/OZTdzNDR89AvxCqtOWMZt1XP4lubUpa/kgc
	uHs2ji2wjJ6a1lIMl20w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHxl-00000003zli-3FpB;
	Sun, 06 Dec 2026 19:31:57 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHxj-00000003zkz-0W5Z
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:31:56 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48dee593f18so2826542f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585513; x=1797190313; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=wBgkHkMNmVrtmwM3zy03lpPgXxxMH5HRSAHPzxeVpLvjNpHIy4Rd3C5CCbeEx7vO9z
         ieFvlqU6g6Atif83RpFTwGvKW6uHUDfFYRDD7ormrh2u8QPzyprNxkW1rAQV/jv7+e3U
         0TEVkpofFNMRAJpFP7gNfbYb2EmtevOjH78YKyWCYMHuAO7hFq52zPNK4QqO/5NVtoeS
         ofzU5eH7CDafUd3jtpGjhKinHyUgdV9aY+k6OxBYyyHN5IdUltRM/7fAvrllhfXfVfqD
         3xc5yZawm3ogszKQiwacY4mr+RrYCW+J95D3NE2aDieJqPnSxsx3I680Fp2atGlbGRhq
         SypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585513; x=1797190313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=N4vhCNz3lSGQ7zOrkdQlRNe91t0ZETcgQUE1PRnhdeIMKnVWdLOgDi0N7tlGWANBYV
         SPw9pDrzBpmsYwOqz/KUk5Trtcxtpnvp2XSdNWdCFs8wvrX7SMWsRXbA+FzzXJpB3oiK
         zJrnAiw8fWHg0I5A+iCTII1E+ltB8/dsAhvRb5XPLKXl2RpE4jaJMNwWl3FhGJ3RZeo8
         zBFswmd30QA9qxBN1o6o6RIi/cS59JlaHurJC59hiqKe+pnC/Brg7aBnpXFn++E7Kzds
         ityoPrnOFUDPzbFd0Dfx1ZEV575koWZR52Crm5EHpFVOIB0PhHm6HOypO1MOmXTv8ZhW
         hX9A==
X-Forwarded-Encrypted: i=1; AL+hErElguH2/o44uyWiNyfIejPYlpEgqQ/TEhFGW8xqxlDlezNE9mMb1RBCk7pw2bIJNBEhJUp6l5TDN54VB8eNb9qE@lists.infradead.org
X-Gm-Message-State: AB4q+uHtuaKK5f+Mg3c+/wlbW7sgDfpm68vi8kJ4ATUoBlJ7oCPB/CKW
	2wb3k8PBYNFc94WAidv1JlVzx6/wL+Dbbkua30YqC5O2dHhYmiJ1OY0e
X-Gm-Gg: AZFdTZecmki+qTGJ/VNxbZSo6Y9q8gSy2twTGNuzI7c2ctDgwDG4PvrJ4B9+kW5gP5z
	zKKtxxSRUPKKJr4z2QYmSkB8xP5fI7pK79WDanCH1JqwI5O6FWtlrUqifp10m7+aHl4KP5hZJjG
	1AX0MiFiusoE7msRYP/FWYRrtWhSSyBQu/PBpEXetZWXB8GTMRocTw7sIAhsn9n4+SCreFhJmce
	EuOAgcngFyq4w7j8RLYvKva4qsI9NChh8G0VfBFgNqOvPWjdH6xchheNjprbesYBYzX2t1KgZcV
	7TDORrBLz7kDszllO6W+0nxV+3Z3Aa3I0xUvBL+7N3kgIRlG54l7IfX4gb+Ot3k1PryiTYmF1Un
	pNoFrNWsaZiEMU6xthLyGcTVTTUhMRqx/dI3sDdYnugguCZZQCSAXvXfH+OjU+U+59/lRjRHzRE
	Z3ucxcYxCDJ5eEe5Lk0Zw5YhWAJGhQ4yAsTru7bGgdpCPZKQhTS+RNb+UeUhYmkCY5mgaz/BUfD
	nGlyBOXsX1UIq/OV2qVURL2MukD0mF04PXtKpcdnn972Cs1JIufi/Ah9uzf3RIgdWHEUZDoc2jF
	CcnEGRYYUQKUeAO81KlQL3lOrps=
X-Received: by 2002:a5d:5550:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4d1ec16d42cmr12618507f8f.44.1796585512652;
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm19151230f8f.18.2026.12.06.11.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 20:31:44 +0100
Message-ID: <20261206193146.136175-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com> <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113155_182965_04A2AE1E 
X-CRM114-Status: GOOD (  10.27  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

On Mon, 7 Dec 2026 at 01:47, Jie Feng <hjf3108@gmail.com> wrote:
> There is already a patch for additional CPUs, see:
> https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
> https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/
>
> This patch can be dropped entirely.

Thanks, you are right. I was wrong about CFE, with the direct SGI from
Linus' patch only the target core wakes up, so no pen is needed.

I tested both patches on RT-AX56U, all 4 CPUs come up (4 boots). I
dropped my SMP patches, v2 is based on soc/next with your and Linus'
patch as prerequisites.

I sent my Tested-by to both patches.

Thanks,
Wadim

