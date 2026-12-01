Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386DB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uEOuRMme;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwJdAd5v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LVAvARAGp3S/cZb5q2KqheP6bzh0Kj3r7R7yODlnU7Y=; b=uEOuRMmeoF1FZ708X6XMBOW3k8
	CiZ5WBI4fhWq5rS2so4CCllZ7UPoynIfVZAwXdaqNGOHhqcix5APYGKEEj3vzB2dAEVgZ5iNKv15a
	pODdD4Bps8r66BH8/F1diUJb6x+c45/RxFGth+Kc/6WL85hD+/EEqQYHpDW9NMn8//fvJhEdGI/rE
	FBvMqWuLu1osaS39vFg6k53YcmnE8d/WBldi+sszzOgIL58vSc1GeQoUGaxlUJHK0XhNTYwjPRNaB
	g0znhkGPyOmz4lT7lfVb0ho7w62IhrmhJdk0uXNDb9hs2lbhXu9V/AorEGir9Qxib0FbBePCcaLMj
	Y9SHfbwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYT2h-000000097zy-468s;
	Tue, 01 Dec 2026 18:57:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYT2f-000000097zp-05jO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:57:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B84060E4D;
	Tue,  1 Dec 2026 18:57:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8471C1F000C1;
	Tue,  1 Dec 2026 18:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151447;
	bh=LVAvARAGp3S/cZb5q2KqheP6bzh0Kj3r7R7yODlnU7Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AwJdAd5vHpPXb2B/NYbduCHjd8D1WVkqFkzZ2XK0XZc7V9UPnvP2gPnz/OrdFQ86s
	 0gnRY3sxPFCB1Ak33HS7lEhGkvq3Hf4liuwvf1epHvGAVVUaj4vTxEblbMJFTaMmn0
	 DAKA0iGYnHCg85KkN8qtRyRJ90QLuKai32KRL596VoJQInSGrqS4S6SqZw9haNk9bM
	 WZAwc3X0iIvC4op8/7Zz4VQLZFTEbjgh2HlTwSZXpwKTcDgf5thvWEhoekV15Uzadh
	 /djUE951rK6yD1U89EnJgMpvehzcYIjKn1quO5bTKlnrG1q9QZ+rnWWeA8K9ORXz94
	 P8omHbpuWswsA==
Date: Tue, 1 Dec 2026 12:57:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Mike Leach <mike.leach@arm.com>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	coresight@lists.linaro.org, James Clark <james.clark@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH 1/4] dt-bindings: arm: coresight-tnoc: Allow
 arm,primecell-periphid
Message-ID: <179615144115.2775228.10745787120219872024.robh@kernel.org>
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
 <20261118-fix-tracenoc-probe-v1-1-0298dc5f05ac@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118-fix-tracenoc-probe-v1-1-0298dc5f05ac@oss.qualcomm.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 18 Nov 2026 15:01:43 +0800, Jie Gan wrote:
> Reference /schemas/arm/primecell.yaml and switch to
> unevaluatedProperties so that the TNOC device accepts the common primecell
> properties, including "arm,primecell-periphid", as the other CoreSight
> devices do.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


