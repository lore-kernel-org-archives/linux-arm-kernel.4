Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA420606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 18:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tEgFy3BM;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=eIXR67X7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bTEPXHiUBg+vFGYPjJEdLJjRi1alhyigKgPxAhu0sSg=; b=tEgFy3BMbjBlxm
	3bO8KGxe+OYjwc46z8dL7oDnEXuJvhZV3AS3nY7hXyHFzoYmP31ap+L93PfPOh7mhSKTLIJ8aV0fm
	FEUNj6surhyIckDSLWWSvX+WXMHDGIzqTssLIgH+Cwz4yTJLXC+WBG5JzTPLC3Wq97dUjF9QY6T/H
	HKHKDybjLOANyYsG3KfhuUMIVAh0IMVLXqSQ/0B3g3lPtA5nN8N7tj+jAyZ5YwCRtV4WZGoOUNMaD
	9frsB7LcrW3obhEpZ17/tS//o4SwGbQH9GiyM229KGjJnj73E1/8KDdYyO++/wpgkCR4dFAM/pWv/
	hA84hnh/MqUIPEUnPJOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhW8O-000000003ud-2Si0;
	Sat, 26 Dec 2026 18:04:48 +0000
Received: from out203-205-221-239.mail.qq.com ([203.205.221.239])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhW8L-000000003tv-2wS2;
	Sat, 26 Dec 2026 18:04:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798308283;
	bh=bTEPXHiUBg+vFGYPjJEdLJjRi1alhyigKgPxAhu0sSg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eIXR67X7wbgUZLeHpuDgnIrvuOImbBtb6YoQk7eI2X5XNyIVG/p7LYQa5ZKE4Prjl
	 b6aUNks+5MEtOfepqnmrbByq7LOKddDHcZHhNkbyLhgpfHiTyIbL0MmkIlh7truQnt
	 dwWUg0jqA4k10zERynvZqUq2i40AzwV3oaUj/OKs=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 1290BCB0; Sun, 27 Dec 2026 02:04:41 +0800
X-QQ-mid: xmsmtpt1798308281t6yu3dmvy
Message-ID: <tencent_CE727716CC93B94C65F98B991DB90A1BC00A@qq.com>
X-QQ-XMAILINFO: MwBdWHbzGTf0ZPIbfEs2RxyjIFTKYVk7DQBFSkQOjW60YUFM++N5ROOn+6docm
	 H91nsLOMkvH1X1gMkvfBjBNbxxpS6kZEbH+Ct5GTFzjZbrsRM48tlIBopue0G89T4Lwxys7qPHhW
	 CaeQjFZOPCD1T1hsLtH4DFRuGheZNY6mmX9/fMOdydOuran5pd9QesagDMVx69dG5deSctPZr3oG
	 wqenqLIMItRJpACOJVE748oj5IgUkHB/xyS4UnmZxsinNE9Okqj/0jCku0SowrmhrAuH7A8W5Wf1
	 Zl+bveOr4XwEQnKNf6U65m/s8766WSOM97mS2UShElAjdhAskZqsuN9t7eWXm3mstkXi8U2jNeb1
	 TUL7OpWGGpNTEfolrudWqwkJE/76a3q3hfwXUqoPdhsu99H4Vn94fr9hKt51KZqtOPILIsum4Qr/
	 sQjnp9SDxzo+xhaIy7KvaOdxVqJ/S+SAwjF3Wnh2qjZ5+t7nNdgzBlOBgzP42auVRbBR5Lt9OMK0
	 3Dx070TopgWtrMvxfm/6tk5OVU1XrS9aW3c+8i38VVZl1lPfdPc57/wW+uaMCJNy5NzsjriNVhSQ
	 s9+Xy5WzJEKfPgK37eJBRqqhs5SqE2uWkEGmob9CWFDh1cWjL8oxV1oFfSCEZ23nK4Z3UFOnZdaF
	 AwSn1yqHAj47B7VsZc5d076dbpY8+fhxpViB/y2Km1cd6G/L1lgAcECREUFAcDeQyUyllD0X40Bb
	 wTV+Yz8ogdUPodSYgyqZpOt+OcMAh+B42qw8MF5smP/AIxNjoKVn/AhP94W5LTIwHwNtcClTcVcH
	 GI4ZM556FrrnqP/vpJmDbfVqenP/V82FK7PRNDiu7XiPXkQ/rhr/9JPlKUkw8pY5K0rumsxeHu/R
	 44EdONL7uDE0txsts2vglNlzAGvhWi32I2GQ5iWpY+YFWJe+d1KiSKNC5RvWkxKtiib9zpzsUZbW
	 3L1XhOSQ4cj1R1frn0WZsvMMdKEd86NmuUrhke/0CINaAxxA8/jFdKgy7R5fIbejEpFwBhmBv0E1
	 JozvdGQiHFmDuIUUk72hU0HmJ3hpmHlx0CTVWew79zm8dwyXN+
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
Date: Sun, 27 Dec 2026 02:04:40 +0800
X-OQ-MSGID: <473c5989c52da1cbaf077ab1e8cb524a@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: sashiko-reviews@lists.linux.dev
Cc: Heiko Stuebner <heiko@sntech.de>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Yan <andyshrk@163.com>,
 devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v3 4/5] arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook
In-Reply-To: <sashiko-outbox-288658@kernel.org>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
 <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
 <sashiko-outbox-288658@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_100446_175049_C6DD4207 
X-CRM114-Status: UNSURE (   6.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

> Should this connector node specify pd-revision for the HUSB311?

Thanks for pointing this out. In our earlier physical tests, the
GenBook reached rev3 SNK_READY at 5 V / 1 A in both plug orientations.
Those tests did not exercise Get_Sink_Cap_Extended.

The binding describes the HUSB311 as a rebranded RT1711H with PD 2.0
support. The rt1711h driver leaves extended messages disabled for it,
but TCPM can negotiate PD 3.0 and try to send an extended response.

I propose adding this line to the usbc0 connector in the GenBook DTS.

        pd-revision = /bits/ 8 <0x2 0x0 0x1 0x2>;

Would you prefer this connector property or a common limit in the
rt1711h driver for RT1711H and its PD 2.0 variants? Can you confirm
that PD 2.0 v1.2 is correct for the HUSB311, in particular the last
two bytes (0x1 0x2)? The binding specifies PD 2.0 but gives no
version number.

I'll wait for maintainer feedback and retest both orientations and
dock operation with the agreed change before sending v4.

Thanks,
Ruiqi


