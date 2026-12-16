Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCCB606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hyVkkyTV;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PwEadGCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tDUceW2ezD56l+eGchnjS8zGbT5GoLO5ci60FGXcxaM=; b=hyVkkyTVKqris/ZVtzN+SDdBD+
	0DaOoUwA/GGVNncPoD0AC+7T//qZbrJ5cpxhpv8Lf4zeCt22MLHxgz1gKQi2B2gisYMkUpCaCe55L
	FIVLKqSPzS7C/EHs9APCBvmwuqhX8YU5oRjiFhBvADHDFnEwMQQyw84fsh0XSIRUBHWy3JhGpmQr6
	RwlSdPabpS7EFVLBvctnMNG87Weh87Yk7cErCxjhTv4X0Y8UiK8GMgfbkXT8//QrZpwa9BpXehGNX
	b0PT8C7UZPtKP+okxHmA61dPeJh58TxkhYuLyTZK3aiaDCDtvxQTYY3rAgdPrpzm9rS1/HBeMagLn
	eiOjdn+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnqx-0000000Dfye-1lUE;
	Wed, 16 Dec 2026 12:11:27 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnqv-0000000DfyB-1ZtA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:11:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BA0E2143D;
	Wed, 16 Dec 2026 04:11:18 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 37A8A3F628;
	Wed, 16 Dec 2026 04:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797423081; bh=WwpX/FPSEQiCcS68Ig4bjFv07MNTEAiGsEVjM+2vhXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PwEadGCZX0EVoicTywm2W00xzdyES8OSQqxl5H+HvWELky+nb0+ka79Qant0fo++I
	 DqnZ5mCAq2/kr6o2I9m08mrDpck/MBsOaMQCgxy/zL8CLcJRdMIZ0+OXcwxCFuZvpM
	 PQYV7PHZiCk/8R3XGkFwtvC3j7DINOoIRMIBUO3o=
Date: Wed, 16 Dec 2026 12:11:17 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64/fpsimd: signal: Require ZA context when
 restoring ZT context
Message-ID: <ayJ_5Rllw2va3CUw@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-2-bradley.morgan@linux.dev>
 <ee1998f2-69dc-419a-b388-dd4e08cc68d6@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ee1998f2-69dc-419a-b388-dd4e08cc68d6@sirena.org.uk>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_041125_567563_AE7AEC04 
X-CRM114-Status: GOOD (  17.85  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 10:48:26PM +0000, Mark Brown wrote:
> On Tue, Nov 10, 2026 at 10:18:35PM +0000, Bradley Morgan wrote:
> > When restoring the signal frame, restore_zt_context() checks whether ZA
> > is enabled via thread_za_enabled(&current->thread). However, if user.za
> > is omitted from the signal frame, restore_za_context() is skipped entirely.
> > If the signal handler touched SME prior to rt_sigreturn(), ZA remains
> > enabled in current->thread.svcr from the handler context, causing
> > thread_za_enabled() to succeed and restore_zt_context() to write userspace
> > ZT data without restoring ZA state.
> > 
> > Require user->za to be present in the signal frame before restoring ZT.
> 
> I supposed there's an argument that the signal handler might've intended
> this but still, this does feel more sensible:
> 
> Reviewed-by: Mark Brown <broonie@kernel.org>
> 
> though as the Sashiko report identifies we still leave ZA untouched if
> both ZA and ZT are omitted from the signal frame. 

For the benefit of others, I don't think there is any real problem here.
Sashiko has correctly identified that the documentation is inconsistent
with reality, and I think that's a documentation bug.

There are other issues with that documentation, and it really needs an
audit+cleanup (ideally, merging the SVE and SME documentation). That's
been on my TODO list since the last set of fixes...

Sashiko points out that the SME documentation says for signal return:

  If there is no za_context record in the signal frame, or if the
  record is present but contains no register data as described in the
  previous section, then ZA is disabled.

The "no za_context record" case has never been handled this way
upstream since the introduction of ZA context in commit:

  39782210eb7e8763 ("arm64/sme: Implement ZA signal handling")

Upon signal delivery, where SME is present, we always create a ZA
context. The value of PSTATE.ZA is implicitly encoded in
za_context::head::size. Where PSTATE.ZA is 0, there is no payload data,
and za_context::head::size only covers sizeof(za_context).

Upon signal return:

* If a ZA context exists without a payload, PSTATE.ZA will be set to 0.

* If a ZA context exists with a payload, PSTATE.ZA will be set to 1, and
  the payload will be restored into the ZA tile.

* If no ZA context exists, the live A state will be inherited.

As per my other reply, this is consistent with the way we handle the
absence of any other context.

Given all that, I don't think any code needs to change. The
documentation is simply wrong.

This only matters where someone is manipulating signal context, and if
they get that wrong, they get to pick up the pieces.

Mark.

