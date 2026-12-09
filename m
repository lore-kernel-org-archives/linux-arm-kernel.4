Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662B2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sPKvTitW;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=slzP31q6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TYt3BVBetUWUPzt2DMLpK9iPZG7i9AzAT5swZbRAS+I=; b=sPKvTitW25CVYc
	ArUNtTFz+zvm8YNyyXJMvgGLjKnMJ7c5wDxFCWTx8sxw0lykeDHXmERXSh5qAvzGWprU+/LL39XQx
	1K8sYv/l+Z0mz7rUGm1lvvNFzv86UTy+AhUEmUjKsWL5DK1lS/1K34GeH1kwJm7idPS97E/y+hmnK
	YJcdPjk6HLOyXJxiNMvDLgE4527h637Gl9hkuxIJPvQyrYNVNOAcYNzIH4hNdCI+Oo0uWoYAJmpC/
	eRyQ2MzSUp+lm1uAhoibntuYozL53QB9nKc7GzbFTcw0+Gyz7Td/1LPpj0nBRUB5fPXlUKO90DtQQ
	wyeShD9JTrE+21xA4sow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGHb-0000000BvSz-2dSe;
	Wed, 09 Dec 2026 11:56:31 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGHX-0000000BvSY-1i70
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:56:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5CBCF1476;
	Wed,  9 Dec 2026 03:56:17 -0800 (PST)
Received: from [10.57.34.15] (unknown [10.57.34.15])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BF3653F632;
	Wed,  9 Dec 2026 03:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796817380; bh=cpasRKFeWs0mm9FJNLB352y7nxKbBXT3FLB+HlUxqcI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=slzP31q6rNRGh7T3GrRJOuzgCfUJIo/JxTZj9+Najzh+9k5NZwS77KsGBnuj6gbjM
	 w/uMCymli7xuXCoYfA0vAJrdlQCuH4ohDbKe/vnBcv2q/tSV7fLf0wHsLkuQtMDjw7
	 Ts9P/Rmy4Xz3GB/GJtSmYFPfqfJ6gvweRufmIyD4=
Message-ID: <083fd329-a9f4-4ec5-8528-d0f1566e782e@arm.com>
Date: Wed, 9 Dec 2026 11:56:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
Content-Language: en-GB
To: Jie Gan <jie.gan@oss.qualcomm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
 Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_035623_572282_C85749B5 
X-CRM114-Status: UNSURE (   6.80  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 01:44, Jie Gan wrote:
> Add DT nodes to enable
> ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
> devices on QCOM Eliza Soc.
> 
> dt-binding dependency for fixing the probe issue of the TraceNoC device.
> https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

For the series:

Acked-by: Suzuki K Poulose <suzuki.poulose@arm.com>

Please feel free to pull it through the Qcom SOC tree

Suzuki

