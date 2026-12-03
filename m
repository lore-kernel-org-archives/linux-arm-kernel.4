Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105D4606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mlSU/iEk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR6SFTzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dj3b8Q6toqY/LQbklWTWoJ+1wOBe5eh7FcYeeOk4+Gg=; b=mlSU/iEkYUzxij
	aHi1qZB2JSxg4Qs1o/SsSH8mWc6VKGCIqW9MCuyrlRnMcPmjwRqU4td5ifwZp86uJ1jvvObehXOty
	A017Wrw+C3JlWTZGKJGRA7HXFV9b51LWVF/EuwA3ShnIL4476CKN8VGruvL7MKEupUT+vwU1MfGtk
	Vx1bN2TkC+IC/w9Lu4kP+W+Hm1LUCuHx5rxh5KpVMWzUtGXwk2Wrcmk8Lc+DdFeXm0CIuZDU3KVP0
	C1q+nRhm00QA7d7r5xp1DzGrWM2l7MuyVc94qk9RK7O2WqSqu6FmOlRHwgNwxySe6m9dfVFrzn+Ic
	u15zSjSYimRRU+Zwhaeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxob-0000000DQvi-3SbG;
	Thu, 03 Dec 2026 03:49:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxoa-0000000DQvK-2jaG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:49:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC451624D2;
	Thu,  3 Dec 2026 03:48:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6A21F0089B;
	Thu,  3 Dec 2026 03:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269739;
	bh=dj3b8Q6toqY/LQbklWTWoJ+1wOBe5eh7FcYeeOk4+Gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RR6SFTzskfuKRCtlL8Ma3jvznOMqGOE86CRWq+sAhCj1GuyM/mpqAnRbFsHhzb9CE
	 3b7SOwhSuO2LuW72uPSiBhwTeCmJSTnX66bRIAC8yiA4W6BhEhKn8CdxSc/405Gx6k
	 GFEDnWFUsXDAduCRizBMXg5X3/3mU/5l9U14VSTLCPhvJzvgqy3exe3uAU6rx5SdhM
	 pyufijWZlrFaQBoT6fpoSG/JdINEyuYseq1xXaSAbJMw28Tk21WMLUL70CUlEdfKxR
	 fJ0//UegkGoXdFP54+1ZthVKlIP8wth6ZWotWbxUv9lxUHWZ7Z6rf8URArchA9PaHZ
	 A+r0yU8usZbQw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] ARM: dts: qcom: kuno: Add unit address to memory node
Date: Wed,  2 Dec 2026 21:48:27 -0600
Message-ID: <179626972586.564856.10523106150154420547.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-kuno-dts-memory-unit-addr-v1-1-89e965f2c3ac@oss.qualcomm.com>
References: <20261111-kuno-dts-memory-unit-addr-v1-1-89e965f2c3ac@oss.qualcomm.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 11 Nov 2026 21:45:49 +0530, Hardeep Sharma wrote:
> The /memory node has no unit address. The dtschema root node schema
> does not allow a bare "memory" node, and dtc warns about the missing
> unit name with W=1:
> 
>   qcom-kuno.dtsi:89.9-93.4: Warning (unit_address_vs_reg): /memory:
>     node has a reg or ranges property, but no unit name
>   qcom-kuno-idp.dtb: / (qcom,kuno-idp): False schema does not allow
>     {'device_type': ['memory'], 'reg': [[0, 0]]}
> 
> [...]

Applied, thanks!

[1/1] ARM: dts: qcom: kuno: Add unit address to memory node
      commit: e610bb097b5d84dd4e988da2495753bfc67a77a7

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

