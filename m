Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81306606BA0E
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 23:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4RZG73f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Q/fGwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NlmLog++TXSRFoZ6x53R08jl7QGEgT7G8tE2E9rBGE8=; b=m4RZG73fyA1KCr
	WDWUUjXuVlvEb710Gi+T7xxSLus1FazgB1uzVH2IdowCOKq9F7mnoGHJxDPCOYgKWa1mGjfQPb89e
	AvFwR2lU2elugw4X8zZkdJOEBLHIO3xTaGUc75mfH51iA9EYzSBMiTfSr7EWiQQJfv2NAtnayUxII
	1yEzQCz8skR5L7lut2vM0+hD+6ZWFNeL8ZzBUQd60AbT7l4o2PcY7AGYQctuRG5MfTv6R1IDeyXMv
	fMYVsEew2uCiDcYwTEaoF7JyXi8ZzeI30ZDHnzZUZDSpf7gsNVyRP7ZNXypA104t9r39sgEB+0pWS
	IG00KRqpGs7HaBpEaK0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcpm-00000001kvR-1uJ2;
	Fri, 04 Dec 2026 23:36:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcpg-00000001kuO-0wHx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 23:36:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5950760CD4;
	Fri,  4 Dec 2026 23:36:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23BE1F00A22;
	Fri,  4 Dec 2026 23:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427411;
	bh=NlmLog++TXSRFoZ6x53R08jl7QGEgT7G8tE2E9rBGE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P3Q/fGwzCzDe9yhWHsh+8wXXJbpxmjWSguYmoSR4zEpSdzjpLxf5k4QrJgzUFzGyU
	 63ZBLvdihwq31xqEMdPNY80bpezVftXqVPaJKzI4gzirNDwIAf4SZP3WHOZBa3h0CN
	 WfsgwLOzwpMZGGKKs0chVuPeDyXvpOjL7fzb6oEc4gGdtsCvGRiX+ryTTXpLOAR22h
	 VlnY/qWUuXFNJSg2enjWLGisk8JIX7AgPv8HzVBQtRZbPjqwSDBwm5nmWpxxQG0kf4
	 5rp5OKpHl+dFsy5SJARuMeeQRdTi9kmayzsLAf5FzIRuzAXs4RXd3gPjIXBGOoBlfc
	 gAe+SkznHJoqQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Rob Herring <robh@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
	Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: (subset) [PATCH 0/4] Fix the TraceNoC probe issue on QCOM platform
Date: Fri,  4 Dec 2026 17:36:10 -0600
Message-ID: <179642739288.1649732.4961249508707856828.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 18 Nov 2026 15:01:42 +0800, Jie Gan wrote:
> The traceNoC (Trace Network-On-Chip) node on kaanapali, sm8750 and glymur
> is described with the "qcom,coresight-tnoc", "arm,primecell" compatible,
> so the device is created on the AMBA bus. To bind an AMBA device, the bus
> reads the peripheral and component ID registers (PID/CID) at the top of
> the device's register block and matches them against the primecell ID.
> On these platforms the Component ID returned by the hardware is
> 0x00000000 instead of a valid AMBA Component ID, so the AMBA probe fails
> and the traceNoC is left stuck in deferred probe indefinitely, leaving
> its trace path unavailable.
> 
> [...]

Applied, thanks!

[1/4] dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid
      commit: 2709244c36f37b8ef01c592afb2736b6060e93ae

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

