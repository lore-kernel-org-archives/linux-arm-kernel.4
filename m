Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1CF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OA0pMf6S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhYQg9QX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=; b=OA0pMf6SVLY8Mq
	JVYangWiay72uM1cO9t6fzThTC1Ej95X8HoAv9DYr3XUGmhwKn42N1BlTb+2wD5Slv2Ae5Uhgp8NQ
	1UN2jAOscDJKZ3vc49RL+VNFQOOnQc2IOmOajgZBeRDxNJ/AVZfs1t1U7ZViaYNReWoMp1eMDkjFu
	q/bAqxOPYdFav6dKF81xf7UmA35cjNywcLnb1dwJt/BcAuudr6KnuqRB3Ja28MpNgjJeod5C9JBeR
	YcwqFRVd6nyvGi/DZpvfD1aOOOnCDZ7wB29XmlS7fMVmSL6ChjadV4skG1jEEcqOLNmfBv1nSQ85a
	DauJl4M/J2tMXEBwZyaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOQm-00000009yD5-1ZDp;
	Tue, 15 Dec 2026 09:02:44 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOQj-00000009yCE-3xFS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:02:43 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c55ae474103so73389166b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 01:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325359; x=1797930159; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
        b=RhYQg9QXp9qTt7bLAIfCzviYxnFAzpDRuMhjf6t3Bmrj1mkZWgRWX0IgymqmqUNH6q
         JxbBMIOISCe0PNE15mYDh5Gjz9lD2jzkr4zDsIGNYPkae8mdiytIt1Ahcz4cZjkBagRj
         i9tQotJWgzs+YZ5cVNAU1zR+BbpCe5U/+iiIXXyAX+qQZws6JQCxmOJI2kSlqGsiNx2D
         86ynd7Awte+c04Apl9Gvb9rxbefpPXw4v/JIChxOUWHYALnm+BEAhfDuD+ROaqCerdjA
         Tq2kpNYh2vPV5D6u/ttzsUWf8taZLXK1EyRWHuhEy1tmcs5dzO0+nHvMwPgmG6a1gtdY
         n2Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325359; x=1797930159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
        b=exDiFA6Nhh8qElrdi+jmZ6ue5McxSwLBog9EnEqV1JEJLDjNHGu7rM4IuaqWieWKOZ
         RdDps1HdNn3F0jGguBWDlKKs26ShndYCWXxmO7Cn4LoCyi8uqrNtE/kTj4UcF6X7yfUP
         ObElvmrjzXdbbEpyAaeXLlexTijNPttgjFS361QhikrqMxCGUuga/szn70wmc70Q6SIj
         oYjv9NpyKlPgyH/nMCn4HmCr2QdxvzWYBGRDj7KwVEwNYKLIMDuwdJs8mQVqwCES2h0A
         I3LdFTmYB9N82w5rRpVs5vlQDXpwS6+koqgersUhTJQYeVHItSkFpz3iY5Q5FupK+TJz
         H1UA==
X-Forwarded-Encrypted: i=1; AL+hErFAU/LfSeh3Lqu5ZPhwD/yFAlrnKJct8/tui3Gdt235pTeZx+d/dtZ9oZuwVAHpKhOwf52rcty6T6HltFRrEc6O@lists.infradead.org
X-Gm-Message-State: APuU4Z/24ICgL6/qWGtc1maIVl//9q9JPX3F9dVAwgadvvAoIg1E1i4Z
	s24On1iIPREznQ0dlq2sH30Uvkjd78rJnbfNU0rB6oU1orCFeQYH2BxU
X-Gm-Gg: AZFdTZexmHCaZhb2cEfUH/T4vAxLMkbVXzEH6qq7oi1GovbyH+y86hf4rxEqTTCI9dQ
	voNPrVW6AyUiu1yRXvcgPockG1A9j1bSvck83YCxrF4oMEK6W4VsjOzOLzpn9cPE11gpnZ6euxg
	gtR90xMD/86xmYwGIP8oRFrXWcR65uD2u73SQLXwlC85ujkB5dOVVol9vnGrOciXqPQFHBtQT4/
	v6LugETRy4EZGutOt8R10PQTawbumiV7ms9ntL/KBmPjhIlQC0G74OUtQSNPgCnhf+TsV9QTW/H
	CdktnCzYW04YPItiyXVTm0Cj7+wqAB+vdQ6knFkcybkd2dDlb/dRdwD1Cjt9LsT1Dfie068FF+T
	3ZqHau/iyFGQnn77Bb8yw1lBnQIUpKLAu6RKaZNfgP7oD0NbQgHu7+5r5j/iQYaPmkHOj2NSBes
	MkIB7Q0KOaW1/R/Q8On8EPsSx3HaVqwW83ohCbE9vFBnGxWmH1sbc1ZU18q+Z4dGNmvR4OYGmrs
	qSCpIlLLEpG0MhUGtZnMTjf7fBDSkskN1JVphWaMLpLvS8KGsO2PMtn7L5T45nqWFDKvyTfeqmB
	Lmta5iorV809OI1iuqwwW7nWaNE=
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr614830666b.35.1797325358112;
        Tue, 15 Dec 2026 01:02:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm34630166b.18.2026.12.15.01.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:02:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Tue, 15 Dec 2026 10:02:33 +0100
Message-ID: <20261215090233.3679843-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com> <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com> <20261214-prophetic-debonair-ladybug-5f5282@quoll> <20261214125309.3215135-1-wafgo01@gmail.com> <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_010242_002974_F3813931 
X-CRM114-Status: GOOD (  16.55  )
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

On Mon, Dec 14, 2026 at 05:21:16PM -0800, William Zhang wrote:
> The reason I suggested the enum is to avoid adding an extra entry for
> a variant from the same chip family. There can be many variants per
> chip family. I don't think it is a good idea to create and duplicate
> many properties for each chip variant.
>
> Understand it may result in invalid combinations, but  it will be
> obvious mistake.   To enforce the valid combination,  can we do
> something like this?   Or any other better idea?

Your oneOf works, but for the schema it is the same as two entries,
only the description is shared.

The file already has a pattern for a chip variant: the BCM4906 boards
use "brcm,bcm4906", "brcm,bcm4908". For the RT-AX56U this would be:

	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
		     "brcm,bcmbca";

      - description: BCM6755 based boards
        items:
          - enum:
              - asus,rt-ax56u
          - const: brcm,bcm6755
          - const: brcm,bcm47622
          - const: brcm,bcmbca

This shows that the BCM6755 is a BCM47622 family chip and does not
allow wrong pairs. It is still one entry per variant, but each one is
small.

Krzysztof, would this be ok for you? Then I will use it in v5.

Wadim

