Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A19606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkheVGaI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psge682e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vLeI72XQ8sYXVFmVcOLm+Cgi/xqhDLtCRzNYVPnjTXk=; b=nkheVGaIXRZo7LlG/EUCcqbNC+
	E3dS/QoXDVpzvXJqDBahwUguB9YKlkWp4GykZUh/ZruelLc9IbzdmCio70UqwI3oaFEr5tDFEiM5s
	Ip0X/D7wlFF1wQh/c1i4LLy0DKfW9W//AbBfVMWSEQD583uQ+gOeX/BD5w3n1/uqYA58gbpn4tSVY
	DrId0ChLOMfsnXfBQK5k/EG59NrSNMPh/PYwzqzXZc6xcogSktUdKyqZDfUVFOuMhM0C9A+QO53H4
	8s0ErLPHm0mYaK0v1TJkXu5+V3Cjoqxozx9HSusHjimTH0q3Z6Lp6srd+IvwaZ7mUJc65loqJbjPs
	RZgRLFWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawDj-00000009ElK-0s0N;
	Tue, 08 Dec 2026 14:31:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawCw-00000009EfS-3pqi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:30:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A84B4419C6;
	Tue,  8 Dec 2026 14:30:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6071F0092B;
	Tue,  8 Dec 2026 14:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740218;
	bh=vLeI72XQ8sYXVFmVcOLm+Cgi/xqhDLtCRzNYVPnjTXk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Psge682eEhnetzuA49j8yHtYA1Tuvde7hpf0go/sGUiIv0EwgK3TfDUeAUHEB689o
	 tnVzACXAE4IWG1dybcpwYd3i3RmlgnTM5mT2YHJIyz+46tw+AqMi00K36IaybO/ErM
	 DMGTDacwA7tiEh+jmAtm2Eupmj1UmtqTG3LEIFWxnPOxifjpGafYCt5e4M5gKOpJ69
	 lmdVsEpWK0cFWjo0JpuK/KIK8mEK4DgCrPY+LL7IKKuBMRe4Pv+FOflaLumYxF9ZCE
	 OR6yE+GT8Bg3zVkmAnw/a6oELDvihunMhApK+L4L8kt2E+dl/D+hfyStWW19azfi1g
	 RbnE9goR/glLw==
Date: Tue, 8 Dec 2026 08:30:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, coresight@lists.linaro.org,
	devicetree@vger.kernel.org, James Clark <james.clark@linaro.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Leo Yan <leo.yan@arm.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mike Leach <mike.leach@arm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 7/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 TMC
Message-ID: <179674021625.45141.12642530091376464588.robh@kernel.org>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-7-dff9ae87327b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-7-dff9ae87327b@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 15:11:35 +0800, Jie Gan wrote:
> On the Qualcomm Hawi and Maili SoCs, a CoreSight TMC is owned by the
> Qualcomm Embedded Co-Processor (QECP). Its registers are only accessible
> from the QECP, which configures, enables and disables the TMC on request
> of the operating system. For a TMC configured as an ETR, the trace
> buffer is provided by the operating system.
> 
> Add a binding for this TMC. The register region is described as for any
> other TMC, even though it is only accessible from the QECP, whose
> firmware identifies the TMC by its base address. The firmware service
> used to control the TMC is fixed for each SoC, so it is implied by the
> SoC specific compatible rather than described in the devicetree.
> 
> The Maili TMC is compatible with the Hawi one and uses the Hawi
> compatible as fallback.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  .../bindings/arm/qcom,coresight-qecp-tmc.yaml      | 83 ++++++++++++++++++++++
>  1 file changed, 83 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


