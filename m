Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC144606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnQUU3to;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf78Yyqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7A+m9iDPhmCpMhjNLMSwBtzx1QhC3kGNFs0IprhfYMs=; b=GnQUU3tozrrDNlJGSJQgSK7S0A
	51CKCf3DOaQqmr7oZ5+iKndBOeJg5VHFXnnLnA3AO4wXx/BUil5l06VXRGqPovQpMz0/qCQhOL7fR
	Z4LW0J6Im9MB2WDlr1jH0psKFWAU+MGRtgixLYuGSPGPJCL3E7yJLielhzTTI5zFd9hHuobuYfzt5
	Dy+6AZlWFzVFS6s1WiBliiog+lzysyzmSFtHyhVS9u39tHf1MNxzNd5ztIAZtM63Bv0pYo5Hy703J
	J7Me/gV6Sw5v1Cl1DZbrEqRaJsS7M71KNSoJ1b/M+plLdW80K+WdhiUYc+Rw3YE44Z/TYw2eYSpLN
	H7S1kY7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaAD-00000006682-0zao;
	Mon, 07 Dec 2026 14:58:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaAC-0000000667i-2tFG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:58:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F13C62201;
	Mon,  7 Dec 2026 14:58:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745F11F00A13;
	Mon,  7 Dec 2026 14:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655479;
	bh=7A+m9iDPhmCpMhjNLMSwBtzx1QhC3kGNFs0IprhfYMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lf78YyqiN6NIMqwi1wha+zJ7SuqqE0Ono1nGLT7TUkDhZfjB0KvrkjRngSu+qQYFf
	 bvmuHZs064G/xHQKnT1W7vyILbwSlUp7CVNz8iFkYH7oFbS+Xk5OeVKJutp+hizVfm
	 nBIAZKPfzSZzWz4g/ls+EO+YeICHh2ELLnBmVQUK9Ua2RYkxh/rTPyFhgoL49sB/kd
	 lyE7YBuVAQhfN8tIXcecYt8VPvfpDsEJL9TQHEpXFBQC/rfbL1ulQ8iEbPIZFm/ccj
	 ZC4AXB3KLXJk0QTiGb2Odb6ufQ2epwC2xEHNiiYhpDfuEm3SF/IONvfeA2bkj2IysI
	 soBQ0zAnlTRfA==
Date: Mon, 7 Dec 2026 08:57:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org, James Clark <james.clark@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
	Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>, Leo Yan <leo.yan@arm.com>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	Mike Leach <mike.leach@arm.com>,
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
Message-ID: <179665547741.4059952.5364922289985044393.robh@kernel.org>
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-1-48926f5a97ed@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-add-coresight-nodes-for-eliza-v2-1-48926f5a97ed@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 18:35:31 +0800, Jie Gan wrote:
> The CTCU device for eliza shares the same configurations as SA8775p.
> Add a fallback to enable the CTCU for eliza to utilize the compatible
> of the SA8775p.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


