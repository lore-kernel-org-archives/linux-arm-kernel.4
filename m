Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHtzEkTz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MoCvsQ87
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To
	:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ezQrKTt+NvXY7+ZXGwRZrrJr4psfS9VkXwpt5yKo6dM=; b=bHtzEkTzqo5CRdbOxXnD61N3ku
	JVJV9M+l6Q3T7nlERuRpnWLpjQVjif+II6Z7pYHD/N+cOCpi8777fnnLfGO1gbCOeNaFTToRN1sXl
	ri0Nj0klRHkQqQc/2vo7aNzKgO/ZjS5JuF51dUqMIZ+90eU2vmOxg1ugyXdLWygr+jSwqWVhXY7oc
	es7HQcB8A6VgMMIENZm8/a4u/6zwfN4qJwpEwzaKWvseAvyKx9kkqCgjGbOtBimOzREh2oD30d7mQ
	5dNJdTyeF5M/Pkp0d80WtlkpHZAez67Kt7PDY43gBJMbaguRT2wJmw2t4POdRkf/WEFZqAtKSVjRU
	F8yY+d2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRp1-0000000AWjr-2FiN;
	Tue, 15 Dec 2026 12:39:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRp0-0000000AWje-3Un4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:39:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3EB07623F6;
	Tue, 15 Dec 2026 12:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC571F00936;
	Tue, 15 Dec 2026 12:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797338398;
	bh=ezQrKTt+NvXY7+ZXGwRZrrJr4psfS9VkXwpt5yKo6dM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MoCvsQ87ObUpQqaUiDoiyR8Z6kGCwcy32VNZMNKf9ZlHno0Qnz33ZP/udTVgddcCf
	 M4CZy8metcS5xobVXMhOW8RI7He5s635PMJQQHp6wQ9HFita4ApNNXdpYfywzkbpxO
	 BYRWhtFvDsy3bkFVfKtKmNzAe2LVNu1ICs834owA=
Date: Tue, 15 Dec 2026 13:29:45 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v6 2/6] firmware: smccc: Add support for Live Firmware
 Activation (LFA)
Message-ID: <2026121506-state-pelvis-bf9d@gregkh>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-3-andre.przywara@arm.com>
 <dc3ee02d-b6ba-47dd-975d-bbabd0ff690f@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc3ee02d-b6ba-47dd-975d-bbabd0ff690f@arm.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: Conor Dooley <conor+dt@kernel.org>, vsethi@nvidia.com, Salman Nabi <salman.nabi@arm.com>, Rob Herring <robh@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, Varun Wadekar <vwadekar@nvidia.com>, linux-kernel@vger.kernel.org, Trilok Soni <trilokkumar.soni@oss.qualcomm.com>, devicetree@vger.kernel.org, Nirmoy Das <nirmoyd@nvidia.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:16:07PM +0100, Andre Przywara wrote:
> Hi Greg,
> 
> can I pique your interest in this new sysfs interface I am proposing, under
> /sys/firmware? That's about an interface to trigger firmware updates without
> a reboot, described in an Arm spec called "Live Firmware Activation" [1].
> All we bascially need is a way for userland to trigger SMC calls to the
> platform firmware, which handles the magic.
> 
> I am mostly interested in a high level view whether this interface makes
> sense, or if there is a better way to address this.
> Some overview is in the commit message below here, also in the top comment
> in the actual code, just a bit more below.
> 
> Link for the whole series:
> https://lore.kernel.org/linux-arm-kernel/20261214150734.984329-1-andre.przywara@arm.com/
> [1] Spec: https://support.arm.com/documentation/den0147/latest/

Top posting?  Ick.

ANyway, no, I'm not looking at any new features until the new year, just
resend it then please.

And userspace shouldn't be triggering firmware loading, that way lies
deadlocks and other nightmares, you need to prove our existing api and
interface doesn't work properly for you today, in great detail why.

good luck!

greg k-h

