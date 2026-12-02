Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195C9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AL4Kc4o+;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=X9mhWpTi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+sCkMMhiNwl9aG9d1Q0xQ0W3EDH2CRDE+LwI/EWhwkI=; b=AL4Kc4o+p/V3jOTO3Bww8GO6+j
	j36jF0SNWq2uMUeIKP4e82ZPK9SloUGaalDJn4ItmuHWm8xNNoIXhRH0nJf8tqmdmLpKACwAHjt0o
	m05mFAQJac5S9lC6tGctEhQb4iklIasNkZgVVIrPHPFaRILsPwhQRUJXum4P1VLEjevXGKLfOgRGU
	OA3W7vxyIx1fZKcaN3eDAShOrNqXOSv53T6Ti420pbfPrEDBmhrXFVzDA74hmt5yZBvT6vaqWCuBv
	RYEzc86LpgoJ7bsaBTIpxrPA53DW4sTNk055bW++n8kK+HlllMrhBnPlVeuXPIhBIcCS3H2C1h2kp
	SnxERksQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgfS-0000000ApsJ-2axo;
	Wed, 02 Dec 2026 09:30:26 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgfP-0000000Apr9-3MIV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:30:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+sCk
	MMhiNwl9aG9d1Q0xQ0W3EDH2CRDE+LwI/EWhwkI=; b=X9mhWpTiNag2h2O0XKZT
	44jxDawboY4taX2Wu0LLlOIdOAlwd4fISr/VdnQmljtAJRAYDfkw62Z/GwldAEeA
	XWJgB1I9lmMZTDcIuv9INM4mZcyo8VkHqYzA0pPcRFLBs2QDEL+yAicgNRo4JHxe
	GrDT03zrqOsHdeV2byOoUcZf4cM5lTPXyaiuIBSipAvhpEbGadTN4psLYR1dhbUN
	gtOi4WIAaOVHfBb6+ZCZHuJwAmLJ1YKRFFOzNKkKm8T/W3BOwzBhiuAkcPh2lIuy
	He5SNaeWEs/UbN5/bBR0K7Rs5xC/oVgYkXVdH/wUuwv1VPgZwXwmle1VdGmqzA8h
	ZQ==
Received: (qmail 680251 invoked from network); 2 Dec 2026 10:30:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:30:19 +0100
X-UD-Smtp-Session: l3s3148p1@jN2YSqNh4IIujnvT
Date: Wed, 2 Dec 2026 10:30:18 +0100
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
Subject: Re: [PATCH v7 03/14] clk: renesas: r8a78000: Shrink IDs to 16 bits
Message-ID: <aw_lKgQ64l0hpCae@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013024_126367_65CB59E8 
X-CRM114-Status: UNSURE (   8.93  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:12:34PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Reduce table size by shrinking DT and fixed-rate clock IDs from 32 to 16
> bits, which is still plenty.

Fingers crossed ;) (Yes, we can change back anytime)

> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


