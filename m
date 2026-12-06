Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EFA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 07:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iA5nXlXc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZ/9SH2Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=; b=iA5nXlXcH4xzqN6N2rsoH2S9cf
	kGe++Dtdc+nNwgx33jWF1KwHJkBxUfLbpRoohmOt58NodT201qUBMGaJBac3Y1R4g7Mehqk71wQRR
	8MMATRRdOaT5f5XdDuRBXtNmQWfOV3waQ0xstyMAV6Wvaq5b1DtA1WyMD0im/B99cg6/xfOpGOuQ0
	dO0DixG/GPtv/Jgr3TkbjXW5F8zdelFz426CqqjyuZLBfuNAUyQiVjvzVRJKdXuJuQD0Yw/TwtNUN
	yrGGeGzw1PnHx0xt0CcraMLpj5iaCHfSKtA3WiNbfY4Ei+v/rstV+McfMFtGAYTWaLlFn0A6IJJHG
	+I91CVdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6e2-00000003NOE-1CCU;
	Sun, 06 Dec 2026 07:26:50 +0000
Received: from mail-oa1-x33.google.com ([2001:4860:4864:20::33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6e0-00000003NNs-28LV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 07:26:49 +0000
Received: by mail-oa1-x33.google.com with SMTP id 586e51a60fabf-4d3dc583029so1512051fac.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 23:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796542007; cv=none;
        d=google.com; s=arc-20260327;
        b=n9KvNmWRL4C2TEocAWtxizOtD/myr53lXlTpua1P6JrVZ1e39v8WjfuSPIxMal8ewE
         5rW6Bi2Kj5UYZeAKOwYjVWAVHIpPky4ea9spY6ZizSuZtUOocrzJfhVg4DvKDOvCm3H0
         0+FRzivonlsoFUKG6HYPwuGt1alDSyXJ/6uVVAxfNYH3PL5au+NbM9JGtYnnv4mNkIA+
         acIUhF/yZA/Ob8KNLc42b47em7rF2TvxeMiSJ9l+XMcgumNgxHLHxCqyJlHJAOFUW9Bc
         0Vapfmf/ML5AxYDfO+DTGw/PZ9xnM+9zUmS6ZAssLuPhYyR8qRLjHvI8upqvaKtnOf3l
         WPHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        fh=tJ08qMqQZHqY7IdJOhAXFbd3KjVqo/rAh53IuKZqFQQ=;
        b=XpbSLJZb6g3STksRZGPyzcnNOxvk6Ksxi2VEKLiwDJDS79XlbrDGXiq3JVM6re5rJA
         IsLO7v3zukiG0tPEM1pDNYZM5JKOYgYMR6e6K1Ptof0aXIV9tckXZG98ULsBFkx0mXpw
         znRnd2lgx6lFfWWGsJ0sptSt2SZltDN9ui+8gtfS1D1Ud4r8UV5GyHtSQBpr8JhkpQGp
         ZqG9gL/QTNNGk+d7gOybV7OzfOj+qsB6K9uZpRp5btzE1y/ZPI6ZHE9K0RIW8M/u5TyO
         xMcQ6hQynTFTCphkNS7lrVouBF0cGCEqQRNCVw4BddfbSKAZnOIfKFL5LgfgxCyVDGRA
         Xl+g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542007; x=1797146807; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=kZ/9SH2YMUwCvd+Nz89BbGL6c3qAN27dTUpLPuBzkMvHiXIjkmxSOpCdjiywjHR/sI
         iSQvDNf6jphNsWwJUWSrGbyRbIT2fCS4IZiGj4hmgTfK3IOwquilmce1zrOQk651/HoQ
         Qa6W2zm69TO/gLthbxvCLnYdyE6GJeFA9y7tOtPx40qYXjw2lkVrfZijrZ2Br7farspQ
         PoPQNJDwHwcLnbQdkF4//B92Z3j+/63nuReV5PBOUHd2MvQMrA9tS64CNTneC4angRnl
         63PKDu5Iy4W25WZtTELlnGfCNou/69oJswjBVWFl0oOvJ4mqUuFfbJZKYNUBqrMA1iMt
         Qx2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542007; x=1797146807;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=lyC7uF6ffOv5wEWKPlaF9ZZ5w/apj8W+IBe4+Isy1dFCL1+BQhxtsWrrPqV8c60nT/
         KM5u1+peLlD3GbgYQ1wPKFd+N5Sq6KXgWlyw8PCNtOiwl0F2slTOlnpPbPuUoWB7g6qt
         ccNIMo+LRi0WvmG+vRx116/gmsAKnnvloncPYKEbPeOBDTf6xHbOigyBpJKl/qBJ0ekN
         3REr3Rq2qpDXIHoycMoIM2yPlO3ryA1R5isaFoV1lTIRClOqb6LHyiZMEuFkJzYmk3Dw
         8FRzZa15pW3WQwCEMhzKGqzRdw8OnkXpWyHQw2wR0Zp3e5bwf+c+Kr8JZScl25EYItfN
         60bg==
X-Forwarded-Encrypted: i=1; AL+hErH/hpOZ5dJyNnyqipdEKuvPrprQV+TB4shKZHygjXLtuSJAkGX0a30zlZvdLaCMeF5cIwuTVHvTBVjX66XsmjuP@lists.infradead.org
X-Gm-Message-State: APuU4Z9Rm3HEs7eNTwnOicHz3GuO+RIDduLyUV4BMWarQce1WZKLFYeH
	GduS/4wGrWlY0h/LE1koRkjMIFVZL3Z3kA9VvMOycElhFeEyfTP5l/KudRPioS90MKJIipT6pHL
	K71ksoHCxjqjcIUwqrR3kvuWXLcI4N7o=
X-Gm-Gg: AZFdTZcWkWqoduMM83jawssmgGizN+1V47kirjCMy3iUN5wgs4ZZDFbO+Q3K1m2Z2n2
	R3dlCF6hgmNBsfEsvSY+SxSsEXRxAZHORl0k2a3RzWtbc/V7ngV7NnZEeQNjdrXRAfY2NbAlErp
	aXC8Tx/FqmTvT3HcjdZHu/wpWUQgS3hshP1tqLclK1kfYIwopJNbcsZTg8ho8onjdCirBuvVm67
	QBfFN4R/dcWnFizzmFSgLYb7IHmkzDoTNEbN1yaGxoF5N0gcneqqQt3Lu6xTgvMJba/nPp2V8w9
	fV+ek6nJOpXO5kACDE2bf4mulXltLy4LxSLPJ7ZxQjf3ozrGcTtsJe2h14hVhUJyHNmZbEfCCfF
	KPhaaWncwPFJDuRhMJmSmXcpihk2A6ykkcf6t3XAzTmk/bQIMRzq1YQx6Ia/8R2A1/O7V2YQG7W
	i5IY4I1clMUdm2SoNqdndxX8XBAg/RI4g=
X-Received: by 2002:a05:6870:9d9c:b0:4a9:4cd1:416 with SMTP id
 586e51a60fabf-4e3d6612109mr5653110fac.23.1796542007604; Sat, 05 Dec 2026
 23:26:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:26:11 +0800
X-Gm-Features: Aa3M54oEGw4wH_fksqTkck3ZzfKDzye9qY57xMYIsbL5X3vT6Coq2sU8uvL4jAI
Message-ID: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_232648_573037_224481E0 
X-CRM114-Status: GOOD (  18.55  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, 6 Dec 2026 at 15:15, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
Vendor sources note this as systemport v2, but since there is no name
collision with bcmsysport, I guess it can drop the v2 part and just
use bcmbca_sysport.
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
>
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>   TOPCTRL flush instead. Is that acceptable for now?
It might not be not fine with TX frames still in flight.
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.
>
> The board DTS using this is in a separate series:
> "ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".
>
> Wadim Mueller (2):
>   dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
>   net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
>
>  .../net/brcm,bcm47622-systemport.yaml         |  57 ++
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/broadcom/Kconfig         |  13 +
>  drivers/net/ethernet/broadcom/Makefile        |   1 +
>  .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
>  5 files changed, 969 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>  create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1
>
>

