Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC4B606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7i6FddH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=bsZCkSge;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MzeGJkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=; b=G7i6FddHWUqAm6doA0WUIBMEdC
	aU/CV3pAQA+ZRxXmWzWbhSulRoZQjkGDIzBMzBmCGctFq98ts1OBA5pVv9xE6hWEC2Ts0makkP++t
	hRtzI1R4wb3V8iF5R3SgH+ItamdF3Ht+5goik+S8pAdGNXSUysBp+5avzZkdrvBxl3cA+JjDJZZAd
	dlOT0nV7IUXisDXSGVyQR8y+ygkNmdyarkgOSOAncMMVUBLS8TqfCk1j9/OzImBgNHSubXB2/Vfhs
	IMPvi0JKh2xSCYd6qrlYcTj4x9AKdC/k0UWMIA8OZ+CCFjreuApIt8vHwK9UjmvE61gtxrnowUpG6
	PBy3Ivkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJu-0000000B6MT-0kEV;
	Wed, 02 Dec 2026 10:12:14 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJt-0000000B6LL-1ctr
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:12:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MzeGJkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=; b=bsZCkSgeQ5tGqf8HrbGFhNSuHS
	UYaMF7vzy1Pq9nviIUZn3kaZ7VNr34qjIDhKgXqcgqY7d8Q3q+n4qTJwlqK/BurFzr3QLJtp7rkid
	biZIB2sFBOvMAvqqGsFU18Vu3hEj4A6oliJ2y81ozZqvAT6os1LUrqLoCrhEL1gX7EANVpn2S1Wec
	zD+wxdi3YC1t9ismfQpIEhso75QIl/ysUr9+cJ8ycmkRDOEZF86L+pZXbhHY5C3JQqr9MnVMBiJHU
	Zmuaj++Ke3rRK4lb2+d3P4IZZBBjlHRwHxX+pSG4x4pi1RORZ5Q18XMyzQ2n8oHOa85DwvbJ56BPh
	z6WXgMFw==;
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJn-0000000C8uC-1er6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:12:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=MzeG
	JkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=; b=LbAEQF4zO0kqUJprn/Cq
	g6HpMQUJIiFOsQES5WKCDPo6uh3nNHrcgpBe2hbNEePYht4L/nyjYNWGLnc4bDuJ
	Memk8fjSC+VDXRMpf16PXf5K/E8Tl5avXUfIYOCjti7eIqLKNGTQy0mtSkzKadMl
	4miU4pKx8RGE/BhDAe5KkaouW3J8xS/1EezTTdvpGHESp5Jvp1cV18cuJIf5ukhY
	63Ikm6yT7SRGp49tfpnX/oOVuZnbrF1TR6/IlW1CAKOJxnN1mAxPRKEPM7AJURXE
	k0I0egkSzzW/uUrfNy+6ZSfKmXBls5huCDduTU9P+If3lMj3SBQ47o6AKAlM39Nb
	eg==
Received: (qmail 698775 invoked from network); 2 Dec 2026 11:12:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:12:01 +0100
X-UD-Smtp-Session: l3s3148p1@+zO936NhYIIujnvT
Date: Wed, 2 Dec 2026 11:12:01 +0100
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
Subject: Re: [PATCH v7 09/14] pmdomain: Make genpd_get_from_provider() public
Message-ID: <aw_u8WmoYpQzlk9A@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101207_467330_99187413 
X-CRM114-Status: GOOD (  11.63  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:12:40PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Unlike the corresponding function in the clock subsystem[1],
> genpd_get_from_provider() is private, and thus cannot be used by PM
> Domain drivers.
> 
> Make it public, so the R-Car X5H Module Controller driver can call it.
> Add an "of_"-prefix for consistency with public genpd function naming.
> 
> [1] of_clk_get_from_provider().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


