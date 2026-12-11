Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9fzH28B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAI3WOYj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vd2P5TMXNWGhLlv04Jz3xmepXRRmGHheot1N19MbCc4=; b=u9fzH28B7eZtcwiRo2c7pXf4ec
	FYs55WGSyyaPgwIqQQZ6itJVuwcwwLtNrih20N9+DCRI/fSsWiK8/kam0ro4lna5SBnBBme5LmmOH
	lU7Zyz0loGb+Veg8msZ3LCZZcfD2PBjyo9ukbuYYCOP2iIvFxRw6fpmq7/gU6zQwFlQVhYLjnPBP6
	c7tIe29kvXWHzl3rIqf4uAKkDkmJiYZTHA5PWrgbKLODGJKvkbdwbJ1ViXdoWwslbf6DTOEJ+9cYu
	hVWlWXPj0HDXu2cIGMDLOHKcZ3TKPYPy0YFqbqBaM4I9SzNLrT47mAtaI/kroDt1rjzcDA2Re6d4o
	X3IEpt8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxoO-00000000PkQ-3s9o;
	Fri, 11 Dec 2026 10:25:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxoN-00000000PkI-46rp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:25:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A5CB3422B2;
	Fri, 11 Dec 2026 10:25:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808A01F0092B;
	Fri, 11 Dec 2026 10:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984711;
	bh=vd2P5TMXNWGhLlv04Jz3xmepXRRmGHheot1N19MbCc4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WAI3WOYjSM8GRi7IfRdXMw5rXsOKZaESz3OLAiKwA3b7gcNK1NhWTRqe8Hh029Rfb
	 uvJ4OnKZ8Qk9S//gT/b7azjujeKf9cvlGJKIlY85RfTjWeJ5MA85lEt9xYn1IjrJ4V
	 fWISRgQi2U0FuHJW+ohRgp/h6aBkItbjf3DTvbMcANLfEzcEFwh7rf7d6DjXVtzej3
	 yfC34FVhRSzFb3AwMImhAxO0vlpG/ls2hwoKDG64Oy5/LvX7kjAKufvAd5RGCe8xcW
	 Q5KyEmOkd7jzRttGqtdvwSpFDzkpcbcQfAJFglZO2DfgvxGFgpC2tw4A0If0QqSrBR
	 F8Yf3WM0HvPWg==
Date: Fri, 11 Dec 2026 10:25:06 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: cristian.marussi@arm.com, james.morse@arm.com, ben.horgan@arm.com,
	Sudeep Holla <sudeep.holla@kernel.org>, andre.przywara@arm.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	reinette.chatre@intel.com, fenghuay@nvidia.com,
	arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
	yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <20261211-grumpy-lush-moose-4bca68@sudeepholla>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
 <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:34:18PM +0800, Huang Yiwei wrote:
> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.
> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 

While MPAM protocol is reserved in SCMI spec, it is still not part of the
official SCMI spec, so why does the code belong here.

It may duplicate the code as ACPI PCC support for MPAM may already have
all the code you need except the mailbox API switching that may be needed.

I really prefer this code stays along with PCC support as MPAM Fb support
as a whole.

-- 
Regards,
Sudeep

