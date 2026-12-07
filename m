Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA901606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XekekOXC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qtw446eJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=442CmgXEm4Gk/hXn7JKYAzUQGRGC3f56uss5FSiU+PM=; b=XekekOXClevjse
	GiHi+VRUBiQurhhm0qm/5epfCVqNZF4VGNMrsCL5m7qCUfk1fnpM4lIvOEpUl0HskGO9/eJvtiUn4
	Wkka1x/8uyQj/nnuWLdO/CpQ5R9NXALciO0ThRS9Lq2XW1EBGVx92vwx9J6N/lin2fS9LhOjQjxBc
	G4xHXrysVPBjjGErFLGfHYHXae7jpVHjSc5ZI6qsPcjVWMdGKyEzhPXJfA3xHhnDCcKTm38yE1ds+
	Z09pg6gPJQJz7Az3cj8sKEX0OUVOVh9O3jxpgidb3FdkLdEMufAEFDJmF7KtW68dkE018ES0Aw5no
	xU6djJ/5Jb6m9d192JNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahWB-00000007gQc-1CQG;
	Mon, 07 Dec 2026 22:49:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahW8-00000007gPY-0AbD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:49:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 581B6624B6;
	Mon,  7 Dec 2026 22:49:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044951F00936;
	Mon,  7 Dec 2026 22:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683747;
	bh=442CmgXEm4Gk/hXn7JKYAzUQGRGC3f56uss5FSiU+PM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Qtw446eJbe0Ee/mMhLs1iqmUVYAUPaT6yqIOW6elx1j14Ab251UG2shiJAvmmKldl
	 lB68rYIrkYD5C5p6JlyPgFpgl1IZwf8C68ZfIsvHP3TrPR3aWzJYf0OWfntSQtcIUc
	 57BrFiHRy6khAdXfvyNTvD3pEMSurcKoLWWSzwxgw5VV0ElJ4D9+FFHUG+Fdt5X9/L
	 73JuZGB+ln6Gu5YVBkl/LOilcY5ogbS8+IODV0rYjqvqsJ35fmxca3bFrliWpazvUK
	 uDTUkfhj6x+niKbpoI3z30rrGVdh2Uo5R60ER+N13VqjkDbGTsekO5h9bBo/YUsnq3
	 wRip7I7IC3gzw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] clk: zynqmp: Fix off-by-one loop bound in
 zynqmp_clock_get_topology()
From: Brian Masney <masneyb@kernel.org>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 michal.simek@amd.com, shubhrajyoti.datta@amd.com, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, git@amd.com, 
 Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
 <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
Date: Mon, 07 Dec 2026 17:48:57 -0500
Message-Id: <179668373732.43109.16915944340202119844.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=692; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=wFwnkMPr1aa/hi3+JNMvLddctnloRZqJ8rMqUhJrZ3U=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFzW/tenfvlo7Kre7on34hLrMfeWi7eyq+eqh4szr/7
 w+N/Qf7O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjI+x0M/1MPF9c+mfk+t11s
 JyNj1h3l17q/Flz1r2pKXHknpuVmowojw3fBKcKy4T8V9BTuNxtcPs5WPNcs5bxi9ewAnrVaU/M
 O8gEA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The topology fetch loop iterates while j <= MAX_NODES, allowing one
> extra iteration that queries firmware with an offset of MAX_NODES and
> writes into topology[] past its MAX_NODES-sized bounds via
> __zynqmp_clock_get_topology(). Change the condition to j < MAX_NODES
> so the loop never issues a request that can overflow the topology
> array.
> 
> Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
> Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>

Cc: stable@..

Other than Prasanna's comment, the rest looks good to me.

Brian

-- 
Brian Masney <masneyb@kernel.org>

