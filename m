Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3874606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4F9nU9Jn;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Jtxfo0eS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pupXMKE2cM7eS1pNeMv1gio3Qz/MSf24c4HHDoE6IbM=; b=4F9nU9JnZHjLRr
	vnN18DOljevReMx9jUa3YTXHeOYQ4GhEP7gJ8M4+yPFBef83iJh5Y8lXP1GMqTJwl/E+hKNp782Cm
	6pd7dRQ+jAqNqxtKpa8PxAw/dcxutVfvmwnhqGbHyEVv58PEnq8eG2rw4VsroP3sMEEFPffgfK/lT
	5EwSPHPV8RdA33gA6cc3mt5ZOOoyq/yiqN1vZ4fTb2GuhmTkjl95qr4g3UKcsFLFWovPXlRzm5cws
	jOyg8UooLa+dQVsL+uOefs7jfDFj/B7fCkyV/wLCX9o2mXUQdkPwTeJcHMhHNPoFDWYq02TOy3Pa1
	nQQMW36i3KLTM1VCVN2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIuu-00000002zEp-3Gwv;
	Mon, 28 Dec 2026 22:10:08 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIum-00000002z9Y-1Fmv;
	Mon, 28 Dec 2026 22:10:06 +0000
Received: from [192.168.0.21] (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id BDC974C2C90B5E;
	Mon, 28 Dec 2026 23:09:39 +0100 (CET)
Message-ID: <8a232466-b5ae-4279-8885-5e102ebafd0e@molgen.mpg.de>
Date: Mon, 28 Dec 2026 23:09:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after
 common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ryan Brue <ryanbrue.dev@gmail.com>,
 Chen-Yu Tsai <wenst@chromium.org>, Daniel Golle <daniel@makrotopia.org>,
 Jianhui Zhao <zhaojh329@gmail.com>, Ryder Lee <ryder.lee@kernel.org>,
 Sam Shih <sam.shih@mediatek.com>, Miles Chen <miles.chen@mediatek.com>,
 linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-18-akkun11.open@gmail.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261221134402.3672780-18-akkun11.open@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798495781; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=pupXMKE2cM7eS1pNeMv1gio3Qz/MSf24c4HHDoE6IbM=; 
	b=Jtxfo0eS0c86o0g/htnTERD8DEe2yQnHIehnsmtzHZWfUGMT6QeEsY3tVwuP6p1zhzVEUezJYeRc
	zQrzAaNK5YAirupCQdOJr6lC4WfoWsHC5aJD+MipPCJCW4teD2Bt9GTXYOsZ7LJdm+7Rl74xw6aONS
	qPU8RaMyyUEOYas3uJuzjAOGGt2HMBKKNFnq3CtVmsKJco9QRzL6U27U0taHFsp9YgN23Im4xAk9SA
	de6VUmk22H8gpOfybnAsR5x6YMR4E1bk8IA7LZxslvLXmBlYbM+NlojstQHclSV+D4KV7a4bllTeit
	IiDGhN8315n7tk4Kqt62pBkdG+Q2pETQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_141000_862124_8DCD8D94 
X-CRM114-Status: UNSURE (   8.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Akari,


Thank you for your patch.

Am 21.12.26 um 14:44 schrieb Akari Tsuyukusa:
> Migrating the MT8173 infracfg clock driver to the common probe/remove
> helpers stopped using CLK_*_NR for onecell data allocation, causing
> a out-of-bounds registration due to an missing dummy slot for ID 0.
> 
> Add the missing dummy slot so all clock IDs stay within bounds.
> 
> Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Without the change, CPU frequency scaling does not work on the Acer 
Chromebook R13 (MT8173, google,elm), as the clock for the Cortex-A72 
cores is not found, and they stay at 851 MHz:

     cpu cpu2: error -ENOENT: cpu2: failed to get cpu clk
     mtk-cpufreq mtk-cpufreq: probe with driver mtk-cpufreq failed with 
error -2

With the same one-line change on top of commit a79543c10b20 (plus 
unrelated local patches), the errors are gone, and both clusters scale 
with the load, the Cortex-A72 cores up to 2106 MHz.

In Linus’ master branch, the commit in the Fixes: tag is 21a99b158f84.

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de> # MT8173, Acer Chromebook 
R13 (google,elm)


Kind regards,

Paul

