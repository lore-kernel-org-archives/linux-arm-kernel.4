Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CF3606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQLH2x1h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3XmrXN5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NSyhkPtAsJH2bA+TRc3F7iZytD2YxSkLwMZI6MM6BwQ=; b=kQLH2x1h8IjmPKf/i9sDMxFwOy
	tTok+kOh3pofCIuFgwAZCkE/LaJgC2giCAzq5yO4dRaqS9OnIgigS+UVlljyPNjz75tNcSkjpx7lh
	Suu2RUpOVHy8HRtLbFHO5nA8TGzAE5fu7ghd+wNmh7HEtmjN2irEYp0CttH/WUtdbNIhlbKhW9Szo
	LJAIVGnY40eFVlIhhZ901JAqRTkHyWjSy2h9MXlMWe1wVdgWqn/yh/UcL8M5tMvDrLcRKxlpaxvk5
	nswwI8QvEUIC5coR+SpYdcvr71GUkTUkQ4ZHy52N7P7J+TQLKePkcrAYDIqDwhyLckjDwTYspqOAL
	HznSvqWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWaD-00000003xOH-0g6h;
	Tue, 29 Dec 2026 12:45:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWaB-00000003xOB-2bCP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:45:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12F4443C6E;
	Tue, 29 Dec 2026 12:45:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1151F000D9;
	Tue, 29 Dec 2026 12:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548339;
	bh=NSyhkPtAsJH2bA+TRc3F7iZytD2YxSkLwMZI6MM6BwQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=R3XmrXN5sdIB1Mpu+jVj6DzI181rOCkj1f/13if6+W/dK5pwQNeK7jlZaSteajDk8
	 qypI0fc3cNlU/RMSyZf7rAryh4MS5J7CofgqecRPq9jJq6ZpHNcam8xGPLZN1nO1h4
	 dLgX0vrd0nlnSpV+u6beWuKzhPog7906dQyteK2wVIfy6VI8OAKz2znGTbMlTgyTgq
	 YrFlY+Qy2wPQjHtmJ6moloT2AnTCuL04g8fcAgeyiEF5MW1tgf4CxCSFngdwcE7kiG
	 JitmmHv7yzZJgEtOmIatDTJNgZZOMG8rjjQnxJlFH0rrwLpjk/DJJYUfs3OC03l7r/
	 yQY1azTuqltxQ==
Content-Type: multipart/mixed; boundary="===============3551767729034503736=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a764f1e070ef7f29c805a9e31029da27e6abdb58e074477b3762d0aee31bc939@mail.kernel.org>
In-Reply-To: <20261229120758.854973-1-utkuerol71@gmail.com>
References: <20261229120758.854973-1-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf] bpf, arm32: Mask the shift count for register shifts
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,bpf@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,netdev@vger.kernel.org,linux@armlinux.org.uk,puranjay@kernel.org,illusionist.neo@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,stable@vger.kernel.org,utkuerol71@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 12:45:36 +0000 (UTC)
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3551767729034503736==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, arm32: Mask the shift count for register shifts

TL;DR: Commit message only: the rationale for masking at call sites
(emit_alu_r() can't tell 32-bit from 64-bit shifts) looks inaccurate, since
64-bit shifts use separate helpers; the review asks for the real reason or
dropping it.

> bpf, arm32: Mask the shift count for register shifts

[ ... ]

> The mask is applied at the call sites because emit_alu_r() is also used
> for the 64-bit ALU operations, so it cannot tell a 32-bit shift from a
> 64-bit one.

Is this rationale accurate?  emit_alu_r() has a single caller,
emit_a32_alu_r64(), and build_insn() sends the 64-bit register shifts to
their own helpers:

    case BPF_ALU64 | BPF_LSH | BPF_X:
            emit_a32_lsh_r64(dst, src, ctx);
            break;

so the BPF_LSH/BPF_RSH/BPF_ARSH cases in emit_alu_r() are only reached for
32-bit shifts.  The is64 argument passed to emit_alu_r() also selects the
flag-setting add/sub form rather than the BPF operand width.

Could the paragraph state the actual reason, for example that emit_alu_r()
has no scratch register to mask src without clobbering a live BPF register,
or could it be dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52520334583
--===============3551767729034503736==--

