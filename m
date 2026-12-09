Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7861B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 22:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XJ2biiCH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7rJLhS/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=; b=XJ2biiCHw5bgHw
	vjMbSLjt28aWze3gbhph4R6EZu5UlStY8HMSqn0dLPV1dAyhpXsCg7lcxMjBKBJhmdWrtUTFzIZNh
	3diNW7Qh4UgVqldV7/w0gmcUXmyHuQEaaySW/zmBthnVEfRlQnscpTgs06/ANJ2qzzCJhZu8R8fY0
	K0Vk0Ds8v4ZcpkjMWqZhHXwq1ad9RZNY1k6QmE4kiDaAtlNGBnnAKsKXn60MF3gO19l5XsrTo2Jrb
	WIFtopEF2LdVeFy9N5zlmMdsPXLWiVfCLWi6Bigl329Te2uCgmAp4Uz2zdMxrDJuuLdF1FEiTakJk
	joYKMwmgve+cfenHeO1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPmj-0000000DNBm-1z5B;
	Wed, 09 Dec 2026 22:05:13 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPmg-0000000DNBF-31kR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 22:05:12 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so2375057a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 14:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853908; x=1797458708; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=y7rJLhS/vw+xXTF5GLAjStCYBXvzYcDpGXzFbDEhBKOMacWHqGMa+Vt1rxNHbQFBnl
         rbvs8vDfkCRAfcJC79EFpWzrdnEGX5+fUHa6qsycAHoLCVSzm8HDZJH58AeJYuWbLbmZ
         r1gYEFFFeIaFJXMlquO2i6kMi9J0wWXwo6nrqIMYvHjgAMxSAfnvdabKPRZ1K+Mwxysv
         Z+vkPgJHpRjD2a7+kniPK6UjoOAKyi87vVvTiDFPbzTQgeis2Dez+0mFlM2XrtltoXkR
         19PXVK3T4eslTBRyideGQ4kCAhUvi9v+TzvCn81d7COvBbecJGhK7kj3w+jH+FCV0Bv9
         t8hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853908; x=1797458708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=CL42j2SwHI6wVmZE61foFqhjoePZcgekvtyUXjDwZwPFg1kTkNvXm0bB77YC1cTdze
         Z75kPIXjQGAv2l26Y4cE0Prne/SImj7VLxHik5Cs7Z0/pTNXuCdMW/6C3a4yB876+AFW
         kDR86jurOBnZGMVGUw4aHTJw9EDVATeSGrc/qOR10KaqPcck2fZ3hQuRVaShtkk6K98R
         gBeWcLFOtc1geFe32INn9Qppf6ITUqFloEmI4U2+t3aCHNH2i3LI1VjS9dbls4PsDdVn
         A4q/sXsLLorl5IX77mbPyCd4L3j0OiRBV0Gh+f2OWy+3gLMb9pFzmP5r0/smGoNxuZVj
         2exA==
X-Gm-Message-State: AB4q+uFpQdxQcZxeXLnUrMa6S3h/u+W0py00bv3LsLbf8jsPFFJLd5Uw
	oUju1ieoQleQyvx+CLoNzqIT/THTT/m/+enEzO7LF/owyO4lZtauiQSS
X-Gm-Gg: AZFdTZc9JGQqV+/7RDOS/E73UgGmXWR35k7MFOQ90S9MX6X/BxV7OzCrWejurbMEagl
	s9oVb5/39NPM6MjQ4HAGz0BwgmiyUbO3zwCsUf8n1CBk65XsSwQEN0TxJwNjaLNFqslWZkp3TVz
	zEKqKLyYFftKI5E6nPF9CsiP+Za61YCvQ5ppv71B/AdFR1jx45Sevm4fi/L/Srwyi3LOByAzhKs
	5rkZqsGdaRcR6VSbC/5RqViZgTvRBOmQwCfH0AAgbz/IyCiAfwWOMYlKgeqSAK+IrvRVp6NeRzQ
	gj++Kqc8NRvsbYNuKKiw8RNordKUScplS4uX2MVQtCiZYz3Jx0KZkfrIfS06ur07h1tzjnYE/IA
	5+o2sr1zDIydnwMTY0o1tiCouGHNED3OzTVW8abE6A5VeZifmL1pC0wdi+Cx9rlncFhsKhz3P61
	YrivqUHOaT/6n58y9TikfAO52WBxMQzFf25y+/ZJ67ExSxskevvx9ifmn+hJBhTpC49RRhrQRhd
	+HlMxp6DL198ENFXQ4QvFX05fjxucFtFoWLLd9R7TX1GbauimYoLgcT3Z5N1KPxfnIr+8sGSJOr
	po6Frax/8WK+6wzWIbZj1qqfgO+7g1CsrmIw35HRpuvhcj0blcwZV/Lyi0vuZxpfR8NGFdW/a1I
	=
X-Received: by 2002:a05:6402:f:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6be65e5a7b3mr1817986a12.37.1796853908516;
        Wed, 09 Dec 2026 14:05:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6cafc0ebsm1118259a12.21.2026.12.09.14.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:05:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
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
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 23:04:57 +0100
Message-ID: <20261209220501.433663-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-4-wafgo01@gmail.com> <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_140510_784226_6B2250EB 
X-CRM114-Status: GOOD (  12.05  )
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

Hi William,

On Wed, Dec 9, 2026 at 08:51:57AM -0800, William Zhang wrote:
> Sorry for the late response but 6755 is the same chip family as 47622,
>  I suggest we don't create new entry for 6755 separately.
> Can we update the existing 47622 entry and would the following work?
>           - enum:
>               - asus,rt-ax56u
>               - brcm,bcm947622
>           - enum:
>               - brcm,bcm6755
>               - brcm,bcm47622
>           - const: brcm,bcmbca

Yes, this works. I will do it like this in v4. The board compatible
becomes "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca". I checked that
nothing in the kernel matches on the "brcm,bcm47622" root compatible.

dt_binding_check and dtbs_check are clean with it. Because the binding
changes, I will drop Conor's Ack on this patch.

Thanks,
Wadim

