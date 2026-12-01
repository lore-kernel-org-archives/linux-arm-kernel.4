Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC74606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sKkzRWGN;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=fR0Uxz8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tqICkVXQSRhhGjys89mHAdujm05FnpCGCRERI2E6w5E=; b=sKkzRWGNssa64JuGG7MHv+JuTu
	eOBpwvUNCrIDbmw4bfos5FPHRULhWB3KmDhRUR3a7CdBbSe09eveLxkD/qe0GHVFF4B3MB4HyyJZl
	tuMsxSGdobEjlnkWiUNnI7ShP2ufOr+FI4z9VIcK0zZSvNp3Ebmxo9sv2nTM5Ks3lE/ueudh5auqT
	uD+qiOYXBEqZJDGO4++0Ta0ArY3xJX59akbDuOdm6aw7Culw/cgfPdTlY7zc6YsXr94/xbi2Ek/z6
	yRS/LVt6rOBwIFUXurDC8LIKuDT+rsMeWEpCdkWYmk3ASY9ISxFnsp0OW2fu06vg0SGFDz+TTeGKW
	6L4nOOwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKNj-00000007Esl-1Eef;
	Tue, 01 Dec 2026 09:42:39 +0000
Received: from out-230.mta0.migadu.com ([2001:41d0:1004:224b::e6] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKNe-00000007EsL-466Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:42:38 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=gs3WCXp6mTQu7tNAIGyTnp+psB9VLnDZi2g+WXtkRDc=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796118150; v=1; x=1796722950;
 b=fR0Uxz8RaR7w/Fe4IQhzhcr0G5jMt448OKqteb3PmiWZZQFurdSZo2NyWSF2rd1v0TTaLX1N
 gGiWJZnRo98SryNd8WOTQ72QKWTITIjrZBrUmJiD9K76UWzJaDZw32E3YOETMoMCV/HKGsPobeH
 ivVm0xst+M1sCllBBpcrnbCE=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id df96065ac6f939be;
	Tue, 01 Dec 2026 09:42:30 +0000
X-Mizu-Trace-ID: df96065ac6f939be
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 10:42:26 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Young-Jun Hong <young.j.hong@kaist.ac.kr>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for
 650, 700 and 750 MHz
Message-ID: <20261201094226.GA817@localhost>
References: <gab995302678.0.1795335886363@nirvanahyj.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <gab995302678.0.1795335886363@nirvanahyj.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014236_439596_4B52F708 
X-CRM114-Status: GOOD (  30.75  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Young-Jun,

On Sun, Nov 22, 2026 at 05:24:46PM +0900, Young-Jun Hong wrote:
> Hi Henrik,
> 
> 
> Thanks for the review, and sorry for the slow reply.
> 
> On Fri, Nov 06, 2026 at 03:45:36PM +0100, Henrik Grimler wrote:
> > What you mean with "using the same P/M/S style as the APLL rows"?
> 
> That wording is too loose, sorry. Let me explain how the rows were
> chosen.

[ ... ]

> > Was it tested by a human?
> 
> Yes. The code was generated by Claude Code, but I set the direction of
> the experiments, looked at the results myself, and repeated the runs on
> my ARTIK 10 board until the results held up.
> 
> Some background: I am evaluating the ARTIK 10 (Exynos 5422) as a
> small compute board. Starting from its factory Fedora image, I moved
> it to Debian and tuned it for benchmarking, with Claude Code writing
> most of the scripts and configuration changes. I defined the
> experiments and how to validate them, analyzed the results myself,
> and accepted a change only after it reproduced across repeated runs
> on the board. For this patch, that means the clk_summary readings and
> the fixed-clock GPU runs described below.

Thanks for explaining.

> > Do you have any references, like vendor kernel sources, to back up
> > these choices of dividers and scalar?
> 
> Not from a vendor kernel for this SoC: the ones I found for the Exynos
> 5422 (Hardkernel's ODROID-XU3/XU4 3.10 and 6.1 trees) also stop the VPLL
> table at 600 MHz, and the mainline VPLL table (b92981de92cb, 2019) does
> not say where its values came from.
> 
> The closest reference is in mainline. clk-exynos5260.c (d39e55e06371,
> Samsung, 2014) has one table that it applies to all pll_2550 PLLs of
> that SoC, including its G3D_PLL. It contains 700 MHz = 175, 3, 1 (the
> same row as here), S = 1 rows from 633 to 1200 MHz (VCO 1266 to 2400
> MHz), and the 1300 and 1500 MHz rows (325, 6, 0 and 250, 4, 0). So a
> Samsung-written G3D PLL table on the same PLL type already runs the VCO
> at 1300 to 1500 MHz with S = 1. The vendor 3.10 tree for the 5422 also
> uses S = 1 on other pll_2550 instances (IPLL 666 MHz = P 4, M 222,
> S 1; SPLL 800 MHz = P 3, M 200, S 1). I do not have the user manual,
> so I have not checked the rows against its PLL limits.
> 
> On the board, clk_summary reports fout_vpll at 650, 700 and 750 MHz,
> and GPU throughput follows the clock: between a fixed 600 MHz and a
> fixed 750 MHz, an OpenCL mad4 loop goes from 31.1 to 38.7 GFLOPS and an
> fp64 loop from 11.2 to 13.9 GFLOPS (ratio 1.24 for both; 1.25
> expected).
> 
> In v2 I will change the 750 MHz row to 250, 4, 1 (the M/P of the
> 1500 MHz row of the pll_2550 table): same VCO and output, Fref 6
> instead of 12 MHz, so all three rows reuse an existing M/P pair. I ran
> that row on the board: fout_vpll and the GPU clock read 750 MHz, the
> fixed clock results match the old row (fp64 13.8-14.0 GFLOPS at 750
> MHz, 11.1 at 600 MHz), and a devfreq run between all OPPs showed no GPU
> faults. The 650 MHz row (325, 6, 1) passed the same test (fp64 12.0
> GFLOPS). The v2 changelog also describes the clock path and where the
> values come from.

In my opinion the values should be backed by some usermanual, or at
least get some sort of ack from Samsung, to try to ensure the values
will work in all edge cases. It is great that you have tested it, but
I do not trust that values generated by an LLM, if it cannot provide
references.

Best regards,
Henrik Grimler

> Best regards,
> YJ
> 
> -- 
> Young-Jun Hong from Hiworks



