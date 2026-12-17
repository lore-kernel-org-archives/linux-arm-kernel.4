Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56522606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Let6hTx6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnLndzqz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=; b=Let6hTx6jEzzyF
	Tcw9uDP8c8GE8DyNCFY4r7YIr83srcw4aI0zVq7BoADQrRe88PKbMg6t9Emvnqye85rFygljDf23o
	r9rUanc9vddR+rLt2KfKJPiHJeBuvlMaR/VfbfWB02c7SjcDuSzA5V/nplWKE5mwzxGu9TV+HTL4R
	+8S5ZjhZXl7c7h6KB7J+o3I6D6YdDWuy9ULHFbFcQgprzLExGtOODIbvwvqu75qMEbo8Q56DhcDjY
	lVYzyU+KNI6xg8TRG85t+ppX1lkXClXu2dqR7hWnbFPt3kUglpLpMalpR88sSwGQNdMC2snINqfKf
	ZX8UuJc8/hAQdZ53kShQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBW6-0000000Gs0y-1U3R;
	Thu, 17 Dec 2026 13:27:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBW5-0000000Gs0e-0N5c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:27:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AE5061B73;
	Thu, 17 Dec 2026 13:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650AE1F0156B;
	Thu, 17 Dec 2026 13:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514048;
	bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KnLndzqz74kFgKYLSWCuzQyWUNOgqGolottFKZxJnAvmE4/CLuLVVSKuoDzbo8CM5
	 Q7rHDrC2+kLLKWIVovNMPnrGvdB0uFOdYMgViHLTZ/bVzekXCW26VF7+7EbQo6+Yq7
	 9/XaZRsxhyHSl3xsRRH9YaHB+rnkIoUWJ+6Mws8voz8kUc8E8N6sZ86les0YpsQ5LN
	 qgGsfX9MQGeUL1X0AfVxvZhKjYOPyfo+XWED+f3PixQ1Kgiif+2Wn9q+0YWzd7WZ0e
	 mCHvIS6ZYYTbEZsZyt+A4ssYdHS1sQQmx0z8T/4SDseIXOUMTVknzPzlQ+tmYbGPRk
	 wX6f2YwWba/4Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, catalin.marinas@arm.com, 
 will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, 
 m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, 
 robin.murphy@arm.com, hch@lst.de, ryan.roberts@arm.com, 
 sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, 
 david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
 <aw_sAlZK4LKIF2BN@google.com>
Date: Thu, 17 Dec 2026 18:57:14 +0530
Message-Id: <179751403402.126338.14852118337622651501.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2944; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=/l2jN4ksfR5Y7ylcv2P6ftvLYIpQTA6FAuL6HSuOwho=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVH5vstHtdyHLD9kfr67Lv2x8oV83sPTbVX41ZpvWDv
 teUeD3FjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIAV1GhuuBwrtf9gQ1/lXP
 NNrJd4Znzss7CwKj2Ra7/ptbcDSrJpXhn8IMlQ8+f7/um5NlwsF7MannSlBpkuDT/dtKywWWn1s
 ezQcA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 09:59 +0000, Vincent Donnefort wrote:
> On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > > This series is a follow-up to the discussion that has started here [1].
> > > 
> > > When memory is lent to the Secure world via FF-A, CPU speculative
> > > accesses from NS to the lent pages can still occur as long as it retains
> > > a cacheable mapping to it.
> > 
> > One thing I forgot to ask during last review, in case of hypervisor
> > support like pKVM how are going to handle unmap from stage-2? As I can
> > see from code pKVM doesn't support FF-A lend calls to unmap pages from
> > stage-2.
> > 
> > I think overall it is important to unmap memory from both stage-1 and
> > stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> > the secure world. Is there plan to support stage-2 unmapping like in
> > case of pKVM?
> 
> Unmapping from the stage-1 is enough to protect against speculative accesses.
>

That's fair, I went through the Arm ARM and agree. For the host's own
speculation, the stage-2 is only reached via a valid stage-1 translation.
So with all stage-1 aliases gone, a stage-2 unmap doesn't add anything
there.

It would be good to capture the reasoning and the ordering requirements
in the zap_direct_map() kernel-doc or the commit message though, since
the speculation part is the actual motivation here:

- A speculative read that hits memory firewalled off from NS after the
  lend can raise an SError, so this is a real host stability issue and
  not just a theoretical one.
- The PTE invalidate + TLBI + DSB and the clean+invalidate to PoC have to
  complete before FFA_MEM_LEND, as valid entries can be cached
  speculatively at any time.

> Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
> the original intent for this series. The hypervisor really isn't the place to do
> the unmapping. The platform should be able to work without the need for a
> hypervisor.
> 

Agree for the speculation part, and the series is what FF-A expects from
a Lender when there's no hypervisor: lent memory must not be mapped in
the Lender's translation regime.

However, with a hypervisor as the Relayer the stage-2 unmap isn't really
optional. FF-A spec [1] makes the hypervisor responsible for the stage-2
of a Non-secure EL1 endpoint, and on FFA_MEM_LEND the Relayer must:

"Unmap the memory region from the translation regime of the Lender, if
managed by the Relayer"

including any DMA capable devices assigned to it. So that's an isolation
requirement for pKVM's FF-A proxy rather than something this series should
handle, but it shouldn't be dropped either.

Also note that at EL2 the EL1&0 regime is out-of-context, so the hypervisor
still has to make sure lent memory isn't left mapped in its own EL2
stage-1.

[1] https://support.arm.com/documentation/den0140/k/?lang=en

-Sumit


