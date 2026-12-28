Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57DC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrVrcJ+T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgMqQmCt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F/pD0LXTR9m92KnUotTlL+SLE1SiE1Vf8KKUzDwrSug=; b=CrVrcJ+TF5FaaTeuxR1aa19UM8
	0HLaj18T9rYRyf7Z2r5DSzFoS9j2JvsdO9UuCkMRMlykvvecr1XLxOhOD5g23XB15DTL9390fFnMU
	nvAIU2KUETYKahxYBMhh0cLwskRDprOcYEzeFc1pywCtEvi754QNlhF7WafJ8GWZWTpMSrCyCS3u+
	4uA8TdHB4+xUbv2gi3P08VQAiRSkimCCjBt2WsYHs+Av8oflBvvcF8Fvk5YPkuczynaIliyOogifh
	bS2FvJ5bqL3AFm9nGi6ngH962IUmikNC22tDyEYY7yBa6OMmPBOkTbbMjoSNc4DKIRwnxZkToXY9o
	KuUHgDEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi80P-00000001uVc-2fQa;
	Mon, 28 Dec 2026 10:31:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi80O-00000001uVO-0gZ5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:31:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A972403F6;
	Mon, 28 Dec 2026 10:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE091F000D9;
	Mon, 28 Dec 2026 10:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453863;
	bh=F/pD0LXTR9m92KnUotTlL+SLE1SiE1Vf8KKUzDwrSug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgMqQmCttgOnBhhYp9KPKVi9ei8F12/07qCOvIYfxYaw9+cZMtGg8pBxD5sio7Us+
	 OtNVAyDSipratSXcJmzQc3sFgJVfvmSAlO1ul6tMBEBQ06wk7qpWUmFTBbDXS34BPp
	 bY4fPfAZzp/7F72MgnO70EQ8cN06UxYwfW5PelX2BTuPmz3xeR8yxAF7BpCttaCS4n
	 ywwTNGgEPsJ/wtKP53wAsaX0+eOzYcg9DgTst6j0NOqnHVcDpEiMijLo8bhLr962ib
	 wNtad9/ZrG9MNYRqze5EstLz4cTIYLU1nWkIvSXviT3Cr9MIPQabwhJMaXeiwh4/ln
	 WUyg7PNwpW9Sg==
Date: Mon, 28 Dec 2026 11:30:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Ben Horgan <ben.horgan@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Jonathan Cameron <jic23@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>, Johan Hovold <johan@kernel.org>, 
	Conor Dooley <conor@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Drew Fustini <fustini@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>, Huang Yiwei <huang.yiwei@oss.qualcomm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
Message-ID: <20261228-fragrant-lizard-of-fury-4dad21@quoll>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
 <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
 <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:19:32PM +0800, Yin Li wrote:
> Hi Krzysztof, Rob
> 
> The link I provided previously points to an internal archive that is
> not publicly accessible. For reference, here is Rob's earlier comment:
> 
> > You should move the L2 cache node to the top-level, define a specific
> > compatible for it, and keep the MSC under it.
> >
> > The bindings were designed without any actual h/w with MPAM hence why
> > they are not upstream. We can still adjust them as necessary.
> >
> > Rob
> 
> 
> 
> > > 
> > > On Nord, each L2 cache has a single MSC and no separate MMIO window
> > > of its own, so the parent and child reg properties in v6 do describe
> > > the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
> > > the CMN-700 system-level cache is split into slices, one per HN-F, and
> > > each HN-F has its own independently programmed MPAM registers. This
> > > illustrates the value of the parent-child model: when several MSCs
> > > serve one logical cache, each child can describe its own register
> > > window, while the parent identifies the cache they all serve.
> > 
> > But you do not have this case. I do not understand how other device with
> > different hardware and  programming interface is a reason for this binding.
> 
> yes, the CMN-700 example wasn't a good one.
> 
> The cache node has no address space of its own because it is a cache
> topology node, not an MMIO device. It describes the cache hierarchy
> through properties such as cache-level and cache-size, and is referenced
> by CPUs through next-level-cache phandles.
> 
> This node already existed in nord.dtsi before this series, without a
> reg property:
> 
>     l2_0: l2-cache {
>             compatible = "cache";
>             cache-level = <2>;
>             cache-unified;
>     };
> 
> Therefore, the parent-child relationship here represents an association
> between the cache and the MSC controlling it.
> 
> 
> Based on the discussion, I see three possible DT representations:
> 
> (a) MSC as a child of the cache node (Rob's suggestion). The cache
>     node has no reg property and uses ranges for address translation,
>     while the MSC child holds the MMIO reg. However, this introduces
>     a parent node without its own address space, as you pointed out.

Sure, let's go with this one, but I do not understand how "This node
already existed" argument is related. You have no cache@19870000 in
nord.dtsi, have you?

So anyway you will need to change existing DTSI in incompatible way, but
I acccept reasoning that MSC has separate function from cache, thus is
distinctive device.

Best regards,
Krzysztof


