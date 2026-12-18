Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF6B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A9IfNoo9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9m5lCaZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s3BZ9lOMeKdYWDVu9zm+/KBMIm1oUGtU3RHAYWUQBgo=; b=A9IfNoo9svIXgZ
	9rJ4floMUAkkVjnLMYW0ZyBNqcKN4dfdgPYM7MQkJMVfFnl/C9vtxJt1i5rTuYFfelNRL1/cNL6QV
	u75qCG80OibOjpHRcH05ZHVgCABN/qb1s0tiMQFZHIQ3vmusiMRWEYfN+MguEx38iKHKPOXMVTg5/
	TraV2iHn/4AwOHwJvVpMSn4apXXXFDKseHZ7yyozYxEREZHMxAMzlg/gd1xnzx8OM0heMaT5xE3lw
	FArg/7lTxKnpDfexjUUBZvjrMl0hxTmGD+hIrAnp18L19NgQRR0sXQcilg5NrzVTWS6VbGiqetiv3
	iV/VizgTRUZNOUAbaA3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaIG-000000030d8-2PqZ;
	Fri, 18 Dec 2026 15:54:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaIF-000000030cV-12ok
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:54:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 967566204C;
	Fri, 18 Dec 2026 15:54:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394C01F000DB;
	Fri, 18 Dec 2026 15:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609290;
	bh=s3BZ9lOMeKdYWDVu9zm+/KBMIm1oUGtU3RHAYWUQBgo=;
	h=Date:From:To:CC:Subject:In-Reply-To:References;
	b=W9m5lCaZfKaIWqGZVdxUpi1sIhmh00QnUJaPspkfxTCctamgwayHsZacIoVutdKiK
	 tlxVV6ldAuMLL93CdCzJErcSF0tygrSGaw3s8G2hc8F4FJiDj9KVBwuC8y0MVmqcUj
	 Hjh1VH12u9BzO5p9CM1AbYKENRLVFUiC1edquHDR4lWVnDNN+1NfKYOeagPmTkFUyo
	 JEBUGSCtnFcMbyFndmJilwTYIW3jvzC4SwedbYnfJAqQxhnKEVqLC7qxOBZOhaN8FJ
	 dhpPtM/zwLiu5YbbZfBOtGekXgecr1qJkGVWB9foNElEnbmvpgHkAA6LPHuec3i+zK
	 /6NUgSYc/IF5A==
Date: Fri, 18 Dec 2026 07:54:50 -0800
From: Kees Cook <kees@kernel.org>
To: Will Deacon <will@kernel.org>
CC: Oleg Nesterov <oleg@redhat.com>, Zhao Gongyi <zhaogongyi@bytedance.com>,
 catalin.marinas@arm.com, mark.rutland@arm.com, ruanjinjie@huawei.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_arm64=3A_ptrace=3A_don=27t_w?=
 =?US-ASCII?Q?arn_on_missing_siginfo_in_a_group-stop?=
User-Agent: K-9 Mail for Android
In-Reply-To: <avcQv3CPk4uxPl70@willie-the-truck>
References: <20261023110710.10145-1-zhaogongyi@bytedance.com> <attf9KALBQyOGyco@redhat.com> <aus7mMS4tXAzPCSi@willie-the-truck> <avHN-qWRu--arO8a@redhat.com> <avcQv3CPk4uxPl70@willie-the-truck>
Message-ID: <9C2678CA-2441-486C-A369-F1A61F567709@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 01:29:35PM +0000, Will Deacon wrote:
> On Mon, Nov 09, 2026 at 02:43:22PM +0100, Oleg Nesterov wrote:
> > To me the problem looks minor (security wise)=2E Yes, a malicious debu=
gger can
> > fool seccomp=2E So what? What is the real problem from the scurity per=
spective?
>=20
> I think the security rationale probably goes back to a5cd110cb836
> ("arm64/ptrace: run seccomp after ptrace") so you'd need to ask Kees!

Hello! :) The tracer is usually inside the sandbox, too=2E If a filter all=
ows
ptrace(), any process in there can fork a child, trace it, and change
the child's syscall after seccomp has let it through=2E The filter then
doesn't stop anything=2E Before v4=2E8, sandboxes had to forbid ptrace() f=
or
that reason=2E

Since then, they don't: Docker's default profile allows ptrace() from
v4=2E8 on, and names the x86 version of this fix as the reason[1]=2E It al=
so
checks the first argument of clone() and socket(), which is what a tracer
could still change on arm64, so containers could get around those checks=
=2E

(Our own docs still have the warning from before v4=2E8=2E I'll send a fix=
=2E)

[1] https://github=2Ecom/moby/moby/commit/1124543ca8071074a537a15db251af46=
a5189907

-Kees

--=20
Kees Cook

--=20
Kees Cook

