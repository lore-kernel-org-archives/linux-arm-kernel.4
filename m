Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D9C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 23:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0+sZ4KG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Nl4zTG9r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7nA+XAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=; b=H0+sZ4KG4d+lX4LSiYe2n7a/ox
	iPcCJ4dCTtKvVhsBsaanAcbMg5j67wqDnVpc5zCEoV6RMgT7+ZOR3KX/DJlWuFxxv/Z+osSEc/QIk
	b3s5MIWVzjc0qj4Z3sfU+73aP2x65KtFGZSzmMnVlcbNG7VlOPjz1VIreyWqiacR6hryj6N5ByQTt
	GaJE5BptG6YUo3aQ8EnUftHc2Pa6ARHZYFOSNXYH+YkuIRVj/RHevUr41gOkJlGy0d7iWzYqlBUBc
	FCjBY7VGDdMKnhID8zS0a8KtrjUdpwerRGq5q9hXOgj6XlVxb9uxJhuTtU1Gk25ZAaQvYnYxOAeft
	VO5ibCgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9lE-00000002A5m-3axz;
	Fri, 11 Dec 2026 23:10:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9lD-00000002A4f-1xiX
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 11 Dec 2026 23:10:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:References:In-Reply-To:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=; b=Nl4zTG9r1p8jqNUErBaynkrp1i
	rLsgVOaAhBS7lmPhqSf1JCR9Aispw/HQKOxwPr9Vinn3sigwCrz6xfgC435N2Kwkpw+PGTlKwx/6O
	1kMwxpPD3TceS0GNQMbDtKwtvpXSaJXTTQMhEmX1bXGu5rWUH0m3ze/6hCEl6yZB0fGMH/jK73PMc
	ULglo5KYLwfDotK6ToI/GIizeG2k/g9K2FWz4rV1owbxl8QKjLWMci1i379o0eoOvX+HJ2iDT2tkF
	B/kun0bq/Pmv219vX26iRJ+zkyeT+sPidhK0590OCF+A+rPvvwGZ+RBNV/YuyVVEP8C6IIeulNJ9x
	UnR1I8Rg==;
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9lA-000000038af-1v0r
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 23:10:42 +0000
Received: by mail-yx1-xb12f.google.com with SMTP id 956f58d0204a3-67990a45e02so1269108d50.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:10:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030637; cv=none;
        d=google.com; s=arc-20260327;
        b=MHleL1qU4lDtEDfTSu/p1Bd4fXfZCpHYarS/g2tAumDWLyAsBr4uEI7xoDeMumIFKc
         /7RKiq4c9144KBBcQAcFnUA9pT9tq4Vby90UdiwH7YDLqdF3LSYSTxbKcTBNrm+I2k+M
         xRRXtMijGAbMLfhJPHyhBuK56EGFlsPf4eaMFyecOSPYlOq6TARVX3fseKUN+sydSHbb
         ZnAcsqRjX3cuJFX/lwF6hnMuSfIElWLfOi3FCB1maT0ZXms9OwikqGIKXWOIN4u3fD8F
         UPBxG69cQYRxkeNau+znFgFKzga6q1BvAakN97hssWMLhM34lXPAShuCW5MNPuWaO7bO
         iIJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        fh=9g5BgJwsMUcXp05nb7EUEHeqLOiGNxxhIDD5YzNEdFE=;
        b=e3Ed82ay88pYQ2kx1+b+OaMs0G+cHfMAqzVTFMCVKddT5RvCs4zx6k+qeG3BoPNED0
         m9jL+RA4Ndn7Hi/kVSHrO3jtJDeR+y4Ti2RgVCp8217qqnKioGzd6B/YYUzqkHAoSO6E
         REuPo6oLCONgSLPUIIwguvNavCRUuaY8oNC0AXxvC/hsRiRC/i05nX1moSfRPbTZq3Y8
         oKpQCgo1dDUdt7K/oOWR+Q3CPAU4sG+/88XFVMr2B6o4kNnhOdp4jQrr6WueXoGP8mPQ
         ZL6nHjK7JRL+eCpmOx2OYfy4BrM25XBlJfrlZTv8j0oxpuqNDCgoEES0u5dIeB1e1Gie
         N8Pg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030637; x=1797635437; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=n7nA+XAtbcIkSOp5+8RobIWQ6o4ofaEx/XBVf9zEboiZ3E1TvL8ES2EDHKhd2Mmptw
         ds4QsTCT1m1nCUSlUk9+Gq6YYvtjp+AnMNmA8BFZbViRfqOEq5lvWgPgsls+P2EnzmxN
         +13U4aWLiBd98EEnK/F/7z1WEjqjq1IR+3VzDLdDLGQnbswNBQKSHJea6KZJ4pGfPsAu
         2OTkx58cyL/ZALxK/bYCWdhxJJvvEWNDGIcJJSJt/qtPJ6vbkpvKv4y3Tfi0V3oSN6js
         IoBEcLX2MG1w0/AO9jK5P8ZTbzHirKMkGgA/wvfh+c9RM5P3qNPKfhO2mnXIyzI3w7IF
         x0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030637; x=1797635437;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=zGUzaisjyVWqRAWNbF+aWZgRvL80bqtm90/dlk7DCfV6bvD/45oNdGF0wcGRx/S8Na
         xfVwyQSH54dWIm/cf3oogI1yHyPHagNfeii3488mc+p0w6PJV9zX5JzHvzTxRZd6ZuoN
         Yuvg+bvv2LTui0zS2/21utjI1p3Ok+D0nPOzM3B538bFkCJNMm93e3kcfTMSnyZ+wW7W
         dNu08d+PdBwttXJkz+3tL9dkK041x0Wn9ocGxV6cbajL7URhA8CHWlXaQB8snxha5Tjz
         EE0g5S8rKRuPyQeyPDPR+1tXPejbg4wUVAXK1he9bD1nd/lYd3IPZBBWv7by0ksQoxLx
         79pQ==
X-Forwarded-Encrypted: i=1; AL+hErGszy7EXB+Pws5LBCIgGobQyikFLRzcbSMugeoxl1lkhNX6JACvbW9bLVeGvurmW3umNFLc+bXlQiueHMUu+7wZ@lists.infradead.org
X-Gm-Message-State: AB4q+uF65fGVVNmEtEeYq/J8q4wgIK97j37C6TeVsej9OWT/NIDTCZyF
	L4JIQhY/hqNWMVZY2w5mAqO05/mImfK4osDn742Utsmpm+Xo/6h3KF4SlYmCTyWS2Mrcz3TnHiR
	H/bV9+infQONgJn9shyqOayfogA1U3ACz/kOc
X-Gm-Gg: AZFdTZc7e/d+kXSw8Hh1zxVY22SssUQIl3H+pMuhFM57HjkRRjbI/2FsfPuALOuj2iX
	2jKNKX3gylaXNrifXRc+8lFk6I44XoZGXaAHe795wmBr+ezV2eKWivJHQTbo4bmAF85ZNtRCejR
	2g6BUtjymv0ZClV6vmdghprwFeVxXt90SruzkgOhoH3c2CHnklQ0lADFaYFCcBwsMqtgP/6Bwuf
	OnP5/A/PQvXeCy/P7zMl5bl3OjnILNezq/t1Ur7Ne5atHec3I5J471C1hzIRkKoflPRYAUY0PLe
	1s5ZUyNnvB2IwCkdy1SnM135FGek5jIkvxV8q53s8fp7HW5mwCgKatWIh1OTql1LYtv8rCfW5IZ
	E6LJu8bQSdbx32bqvU6sPMz4vMFbsfrjPFDXx5LLdnX8whbsDlUEWPCwqeNtZcX4JSACm3szEGQ
	zEdwCTiH3hCI/e9lfx8ptFE8OZaU4+j0ovCshtkfwj5gbDcUFLqd3/7VXCDbdZOJMVgqAZO/fUM
	Kwxve/AfZPdGOV+31btFZMwvrt+qRAt/JSPsnu62g==
X-Received: by 2002:a05:690e:400a:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-680500aa136mr2625149d50.17.1797030637424; Fri, 11 Dec 2026
 15:10:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 17:10:36 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
 <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 17:10:36 -0600
X-Gm-Features: Aa3M54r0-Sw7STmkjoXlr5AxW56DKvlqGyRfltH7GrKQXGC3fWITOjnbmwFlQKc
Message-ID: <CAKb52URSN8YK=PV0v=sDg3=v0JKYqCusiRqo--1SKgkeoD+quA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v3 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	daniel@makrotopia.org, dqfext@gmail.com, SkyLake.Huang@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	olteanv@gmail.com, willemb@google.com, horms@kernel.org, 
	chester.a.unal@arinc9.com, nbd@nbd.name, lorenzo@kernel.org, 
	andrew+netdev@lunn.ch, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	sean.wang@mediatek.com, p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_231040_575965_35DF6386 
X-CRM114-Status: GOOD (  35.45  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please skip this revision. I checked the series against the older
prerequisite branch and missed commit 96a7c38bfe06, which assigned
tag protocol ID 38 to Renesas RZ/T2H ETHSW. Patch 2 therefore fails
to apply to current net-next.

I'll keep ID 38 for Renesas and use the next free ID for mtk-oob
in the reroll, rebased on the Ethernet v4 series.

Sorry for the trouble.

Gleb


On Fri, 11 Dec 2026 21:37:02 +0000, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> The MT7620 frame engine does not carry the switch port in the frame.
> The destination port map is written to the TX DMA descriptor and the
> source port is reported in the RX descriptor.
>
> Represent this as a tag protocol without an in-band header and without
> frame size overhead. On transmit the tagger attaches a per-port
> METADATA_HW_PORT_MUX destination, which the conduit driver translates
> into the descriptor field. On receive the conduit attaches the same
> kind of metadata and the DSA core dispatches on it before the tagger
> is consulted, so the tagger's receive hook only sees frames that
> arrived without metadata and drops them.
>
> Only the user port number crosses this interface. The DSA receive path
> resolves it on switch 0. Another conduit can translate different DMA
> descriptors to the same metadata if it uses the same port numbering and
> needs no additional tag information.
>
> The per-port destinations are allocated when the tagger is connected
> to a switch and released when it is disconnected. Each transmitted skb
> holds a reference, because netpoll can keep an skb beyond the RCU
> section it was tagged in.
>
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  MAINTAINERS           |  1 +
>  include/net/dsa.h     |  2 ++
>  net/dsa/Kconfig       | 11 ++++++
>  net/dsa/Makefile      |  1 +
>  net/dsa/tag_mtk_oob.c | 96 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 111 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c139a1100dee..7f5e1033f336 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17244,6 +17244,7 @@ F:	drivers/net/dsa/mt7530-mdio.c
>  F:	drivers/net/dsa/mt7530-mmio.c
>  F:	drivers/net/dsa/mt7530.*
>  F:	net/dsa/tag_mtk.c
> +F:	net/dsa/tag_mtk_oob.c
>
>  MEDIATEK T7XX 5G WWAN MODEM DRIVER
>  M:	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> diff --git a/include/net/dsa.h b/include/net/dsa.h
> index 09f3043d57f0..edf44a6b73a6 100644
> --- a/include/net/dsa.h
> +++ b/include/net/dsa.h
> @@ -63,6 +63,7 @@ struct tc_action;
>  #define DSA_TAG_PROTO_MT7628_VALUE		35
>  #define DSA_TAG_PROTO_KS8995_VALUE		36
>  #define DSA_TAG_PROTO_LAN9645X_VALUE		37
> +#define DSA_TAG_PROTO_MTK_OOB_VALUE		38
>
>  enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
> @@ -103,6 +104,7 @@ enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
>  	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
>  	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
> +	DSA_TAG_PROTO_MTK_OOB		= DSA_TAG_PROTO_MTK_OOB_VALUE,
>  };
>
>  struct dsa_switch;
> diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
> index bdeb60af764b..fd5108dddf23 100644
> --- a/net/dsa/Kconfig
> +++ b/net/dsa/Kconfig
> @@ -185,6 +185,17 @@ config NET_DSA_TAG_QCA
>  	  Say Y or M if you want to enable support for tagging frames for
>  	  the Qualcomm Atheros QCA8K switches.
>
> +config NET_DSA_TAG_MTK_OOB
> +	tristate "Tag driver for MediaTek descriptor metadata"
> +	help
> +	  Say Y or M if you want to enable support for MediaTek switches
> +	  whose frame engine selects the destination port in the transmit
> +	  descriptor and reports the source port in the receive descriptor.
> +
> +	  The Ethernet conduit driver must exchange DSA hardware-port
> +	  metadata with the DMA descriptors in both directions. The metadata
> +	  identifies a user port on switch 0 and carries no switch index.
> +
>  config NET_DSA_TAG_RTL4_A
>  	tristate "Tag driver for Realtek 4 byte protocol A tags"
>  	help
> diff --git a/net/dsa/Makefile b/net/dsa/Makefile
> index 3cd53124448d..2ffd41adc937 100644
> --- a/net/dsa/Makefile
> +++ b/net/dsa/Makefile
> @@ -31,6 +31,7 @@ obj-$(CONFIG_NET_DSA_TAG_LAN9303) += tag_lan9303.o
>  obj-$(CONFIG_NET_DSA_TAG_LAN9645X) += tag_lan9645x.o
>  obj-$(CONFIG_NET_DSA_TAG_MT7628) += tag_mt7628.o
>  obj-$(CONFIG_NET_DSA_TAG_MTK) += tag_mtk.o
> +obj-$(CONFIG_NET_DSA_TAG_MTK_OOB) += tag_mtk_oob.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_862XX) += tag_mxl862xx.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_GSW1XX) += tag_mxl-gsw1xx.o
>  obj-$(CONFIG_NET_DSA_TAG_NETC) += tag_netc.o
> diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> new file mode 100644
> index 000000000000..93d8f3ad3a01
> --- /dev/null
> +++ b/net/dsa/tag_mtk_oob.c
> @@ -0,0 +1,96 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* MediaTek DMA descriptor metadata DSA tag support */
> +
> +#include <net/dst_metadata.h>
> +
> +#include "tag.h"
> +
> +#define MTK_OOB_NAME	"mtk-oob"
> +
> +struct mtk_oob_tagger_data {
> +	unsigned int num_ports;
> +	struct metadata_dst *meta[];
> +};
> +
> +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> +				    struct net_device *dev)
> +{
> +	struct dsa_port *dp = dsa_user_to_port(dev);
> +	struct mtk_oob_tagger_data *data = dp->ds->tagger_data;
> +
> +	skb_dst_drop(skb);
> +	/* Take a reference: netpoll may hold the skb beyond the RCU section. */
> +	dst_hold(&data->meta[dp->index]->dst);
> +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> +
> +	return skb;
> +}
> +
> +static struct sk_buff *mtk_oob_rcv(struct sk_buff *skb,
> +				   struct net_device *dev)
> +{
> +	dev_err_ratelimited(&dev->dev,
> +			    "RX frame arrived without hardware-port metadata\n");
> +	kfree_skb(skb);
> +	return NULL;
> +}
> +
> +static int mtk_oob_connect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data;
> +	struct metadata_dst *md_dst;
> +	int port;
> +
> +	data = kzalloc(struct_size(data, meta, ds->num_ports), GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->num_ports = ds->num_ports;
> +	for (port = 0; port < ds->num_ports; port++) {
> +		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
> +					    GFP_KERNEL);
> +		if (!md_dst)
> +			goto err_free;
> +
> +		md_dst->u.port_info.port_id = port;
> +		data->meta[port] = md_dst;
> +	}
> +
> +	ds->tagger_data = data;
> +
> +	return 0;
> +
> +err_free:
> +	while (port--)
> +		dst_release(&data->meta[port]->dst);
> +	kfree(data);
> +
> +	return -ENOMEM;
> +}
> +
> +static void mtk_oob_disconnect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data = ds->tagger_data;
> +	int port;
> +
> +	for (port = 0; port < data->num_ports; port++)
> +		dst_release(&data->meta[port]->dst);
> +
> +	kfree(data);
> +	ds->tagger_data = NULL;
> +}
> +
> +static const struct dsa_device_ops mtk_oob_ops = {
> +	.name		= MTK_OOB_NAME,
> +	.proto		= DSA_TAG_PROTO_MTK_OOB,
> +	.connect	= mtk_oob_connect,
> +	.disconnect	= mtk_oob_disconnect,
> +	.xmit		= mtk_oob_xmit,
> +	.rcv		= mtk_oob_rcv,
> +};
> +
> +MODULE_DESCRIPTION("MediaTek DMA descriptor metadata DSA tag driver");
> +MODULE_LICENSE("GPL");
> +MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_MTK_OOB, MTK_OOB_NAME);
> +
> +module_dsa_tag_driver(mtk_oob_ops);
>
> --
> 2.53.0

