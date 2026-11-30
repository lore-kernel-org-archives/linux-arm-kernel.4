Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD9E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2A74qD1;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RrAkBocr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wGwmLLM2t370t2PHMWi5TIKyjD2UqNrUXGxGo+LrDEI=; b=X2A74qD1jhEwhfjdsbjBx4CPRG
	fCvESiEUGdLW7jX86tFIJ1To7pMN3bk+wHbkNCxoU8qwHBOrb8IwIMN77ag/utvyKcO0ptca7hbv0
	ePB8naCIoMASMScA8Oyls4PTwVd6MQbsbul1+Asdeqd83dyn7lh2YZtwEpgE1425IluqjQGgvaGtl
	X+ALLazY8nOzhikD2qGRvPoBb8KLC0UxeHRDUpK4ruegnftUFmAILJjkDraYxdP4RW5PveKfOCZT/
	z1NwcwDa0wqLoDG5Vo9W9YGLG4QpzWfZaBBjI1cbpgWZXxcg73P+dZOmx9T/Rs63Or4uwho+C3+nY
	AfRWl52A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0YW-00000004VS0-0X48;
	Mon, 30 Nov 2026 12:32:28 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0YS-00000004VPJ-0y9k;
	Mon, 30 Nov 2026 12:32:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=wGwmLLM2t370t2PHMWi5TIKyjD2UqNrUXGxGo+LrDEI=;
	b=RrAkBocrYwdhlHM2sJx0ZQwBS9sn1S0zhNFWN+bDvcBIB/eEoO/B4xdoiCY4jI
	ESU+C9SvIRMHFi5MLhTaD8d2155g7k8yYH/1aP57U+CJheZsA5WBFBMZ3JdYgUeF
	8XlHir+XJntjRbAyzLXPpurymYPzSzp/6a40w3xoTh4V8=
From: Bob Hui <bg9oxa@163.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Shawn Lin <shawn.lin@rock-chips.com>,
 Andrew Lunn <andrew@lunn.ch>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 0/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
In-Reply-To: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
References: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
 <20261105-quarkpi-ca2-v16-2-b48eacb64a60@163.com>
Date: Mon, 30 Nov 2026 20:31:49 +0800
Message-ID: <179604190992.11631.3111857109020662695@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3v9i2bA1r2LroMA--.10456S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFy7Jr17CFy3Ww1rtF48Crg_yoW3GFc_ua
	yvyw1UG3WjqrWfJa1S9F47trnrtws3X395Jrs8Wr13Kr93ZF4xXFZ2ywnxGryfJayrArnx
	J3ZIqr4xurWF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_dWrtUUUUU==
X-CM-SenderInfo: lejz05rd6rljoofrz/xtbC+Rhn1GsNbLi9bgAA3z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_043224_680274_DF35720A 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

a gentle ping on this series.

All eight points from your review of v10 are addressed.  v16 is the current
revision and it also drops the redundant direct LOUT1/ROUT1 headphone
routes that the Sashiko review kept pointing at.  Both changes were
re-tested on the board: Ethernet comes back after the PHY reset was moved
to the MDIO bus, and the jack plays with only the amplifier path in the
DAPM graph.

The bindings patch carries Conor's Acked-by, and Shawn Lin reviewed the
sdmmc, sdhci and PCIe parts.

Is there anything else you would like changed before this can go in?  I am
happy to send another revision.

https://lore.kernel.org/r/20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com

Thanks,
Bob

-- 
Bob Hui <bg9oxa@163.com>


