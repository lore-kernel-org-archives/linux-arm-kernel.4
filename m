Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343C3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=STeFfvgg;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GqzH/U6k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GbMwYjv4p2B+E2UEEY9BB0C/p9xwrdFM7lj+C83prkE=; b=STeFfvggv/ae3tFnTkSvv4mosM
	4Wl4Nb31ytK9m6N+g2/O+FbxGnzaSdvcjDLBm8Bzp84CCXnljqbyNTeL1t0gjBUbZsdMsKTQGgFMz
	fEsrMoFkbgDbp1sW8Xfsqc5BjF67tX7Hy5GIpHA5B36787kmh4IXQpD8rD+dM8tmAmDYjsD4jFYw9
	7Z1HVAXtL1UztgmYv8Zjga0DBxPveD4g68XifOd14bOSmitfQ+UE2zR2zZUzDY8ebMaIWVt5Wbowm
	ixAqfKj8lTBFKYNVa84KO9ZsZId+y1b/7GeKJ8S+d1hpuPzFNoyxDyA9t7sZAaKg4+XG80w64tbzp
	0Xipa9lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU5s-00000004vDZ-0TGX;
	Mon, 07 Dec 2026 08:29:08 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU5o-00000004vBf-2GH1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:29:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A590B1476;
	Mon,  7 Dec 2026 00:28:58 -0800 (PST)
Received: from e121740.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43AAF3F7B4;
	Mon,  7 Dec 2026 00:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796632141; bh=UjA2ETKcbu2JJW91hPNyeNqjrw+2BlkNIZnx7p5q8uc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=GqzH/U6klIQpj6G7ua4fpI87NhuDW+MmKfr7vdFx27xKtStID8D9RGbAsY6Rkw1gh
	 kwZLozlbcU4g1wlLKr7x9QUzDtp8Pw+t+RbHFP+/hFmUZNnhV27A52iVwdJPsn19RU
	 GsWw1bSwPUTT/HaZRYw+qQCEoAwK/U7wmXuKM4Lk=
Date: Mon, 7 Dec 2026 08:28:51 +0000
From: Philip Radford <philip.radford@arm.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <axZuQzMfDvPT4oPk@e121740.arm.com>
References: <20261202083635.619055-1-philip.radford@arm.com>
 <axYOKgGmYmx9D2wv@shlinux89>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYOKgGmYmx9D2wv@shlinux89>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_002904_701220_D40CFE4B 
X-CRM114-Status: GOOD (  15.93  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:38:50AM +0800, Peng Fan wrote:
> On Wed, Dec 02, 2026 at 08:36:34AM +0000, Philip Radford wrote:
> >Hi,
> >

Hi, 

Thanks for the review.

> >This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
> >were at risk of being overwritten with an ERR_PTR value if a subsequent
> >zone failed during scmi_powercap_probe() in a multi-instance system.
> >
> >This patch stores the pointer in each registered zone to avoid this issue.
> >
> >Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
> >setup.
> 
> scmi_pm_domain.c and clk-scmi.c also use global pointer.
> 
> Do you plan to address them?
> 
> Regards
> Peng
> 

This patch is only for this one issue, however I'll raise the other
instances of it in pm and clk so they can be prioritised accordingly.

Regards,
Phil

