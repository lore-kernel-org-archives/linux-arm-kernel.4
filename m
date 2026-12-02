Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D14606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kUcaj9my;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Xvo3Lgb0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eVVUVYvXSNeWTW0vhBtO6sGOHlVCZiHRbSfhme3JCDA=; b=kUcaj9myfDN1IGgl6+w2539tZI
	H1n/94XkEk3qhEocAtuZ4batlMgeQy2RKWPjOVY43f15BJoTVDQY1kDoe3RD/EQVPPCkUbahMH3JZ
	ViEE7GFpI2GfN/K1PDI+NCVH3SnY+rzkQADy4u19iuuR04moydlvCdByKivmd6VAmJGOtQSqTP+ma
	mFvJKUAixRQrRwD2Xsb0DvReHIVhKD/chNxDQw0H//wyAdZyzFNvaloHdMET9Saf/J8aaCxAJPVN2
	vvFMXw1LVbqUMUpjqqu/6AHT8Ycuv41sRMC1C5nDJlQ71DM+3LXrzgJg8r8ig6YNd/0eKTKjemoPp
	kg9u/FSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhST-0000000B8ar-2rP1;
	Wed, 02 Dec 2026 10:21:05 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhSR-0000000B8aH-2NPr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:21:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=eVVU
	VYvXSNeWTW0vhBtO6sGOHlVCZiHRbSfhme3JCDA=; b=Xvo3Lgb08wSskiuKYyFN
	iUpuFErt/jWJ5DDsn6x3TOShffmrK7DKW+BFAt+qcvx9Z0P2nKOhS6vz9NrV18p6
	tvE2xbzAayRRwsIPC55iIFYRaTRBurytOl4JxXe1pskIpWnYCKGPkIB5pY/JZ+b3
	MlpnsYgX9CLQEyF06WoKdX7VOZXyM3jiO8wJ4aCQMAe+VlVPHFL9mlKio6V8nWbx
	uvM8N50/Wjg5603HviPxH+j/GqwAjohgvVF+Wtr7MLtgXD4pP3tngrhrhUUClOpq
	keFRaIAUJPIO4MR44tlW00cQ2YFz7rmOrzLqaFYYwZEW7yA1HbWNfgbUoe/e0Jx/
	LA==
Received: (qmail 702745 invoked from network); 2 Dec 2026 11:20:59 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:20:59 +0100
X-UD-Smtp-Session: l3s3148p1@VHvF/6Nh6KgujnvT
Date: Wed, 2 Dec 2026 11:20:58 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 12/14] pmdomain: renesas: r8a78000: Shrink IDs to 16
 bits
Message-ID: <aw_xCrr0xcbaifXL@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022103_909480_3DAFCB12 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:12:43PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Reduce table size by shrinking hardware module IDs from 32 to 16 bits,
> which is still plenty.
> 
> While at it, use u32 to store of_phandle_args.args[1] in
> r8a78000_mdlc_attach_dev().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


