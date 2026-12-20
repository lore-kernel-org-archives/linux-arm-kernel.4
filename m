Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96542606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 18:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fiOcaNvG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP+WvUjA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=; b=fiOcaNvGmMxJVx
	Vifrqigr9nUOyJb5njbQ1DEUBYUdfnxIlYK8dR5xp/bgIXs38Pk4vW7JS8UzPnph6SCZLqZaGXZbd
	KIx6n92tKCkJzhpD9VXEJh9VQEzf9hv1si5Pl4hGKq8l+5MgS5gbeu30ERGjmB7btFAkL3WZNShEW
	HV7cRORJBJHxBnFJShCGbD+VpkePvagu4p9ffn/SSuxNbvDmuoV2wNceT0GcDWeqYlap4TeJ3wxzh
	QjUUqCm74NK+BW/X2GzDCQFBhLM030WY9di4Bj+0bm2gCK7yOyxpqzLcgWA2UyqoJ3Kkr7meW648s
	YvyMqT+tvjG2Q7B08NRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLST-00000006dm2-2HBC;
	Sun, 20 Dec 2026 18:16:33 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLSQ-00000006dle-0CZc
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 18:16:31 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-702fd86d674so3201275eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790589; x=1798395389; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
        b=hP+WvUjAY0UC963lHHeSRd9xkcZHg38ohlVm2F1NzATPnGa/weT2tQaJA2Ro1ULbx9
         q6gXkK3kEKnfi6lDHn4iRm/gB0GAcjmodHqMoG2WnUcqFQuJ8fbeov8yTTtnn74wwvzY
         7gqxKFBbud8T5qpYLCmNFOf4AjGn77a6+hFkUROPe+xF7RFCxvFhchd5IeBBT9l4LgMf
         njIzD030do/BmczTHeP9o0GdeYk1fhOumZxt92GqVl4AHNbr3YxicuHD7R3EiXFXf48X
         4kEQ4haazRBTnY1p0Uu5YPqWVenoPGdzTV89XAZvOgRrp7dZFcoS4LW8DZBTCFnZVimp
         07Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790589; x=1798395389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
        b=i0txIMzS6gdIXaUUf9PyYYaFXRHd49ujPbGOW7ltrKYLSClHfmWVk12vMetpXN4/Fw
         5ztOQCud3jwjTWGzggDecHkTShAwCiBdESnnM1Z1yYM6cqLU4kXdZRXTkkR/n84kxMlt
         ftKc84CU0dl7GoO3rIDEVTZ/EzDGqcaLoKxhd/k1uSUBCdv3QdjuNGKWdJkUyDZ/BDbD
         xkxGXilJZywOMM4SoiT8jVF3gv/BKvgCpU8ifBU03RJl8g7nnT3/SRcIiMVtuWERtr6o
         Ri/JXCaU8OCO9t0j1EK96OvtNFHuXs+wsYOVmwQRPzxeipwPRNNFfPR4xYrcfM1J1pz1
         2wGA==
X-Forwarded-Encrypted: i=1; AL+hErFh7uYYG6+ScdcLRWmZsFOlzlWihoPmjdaNWoqd0WQwioHb/mrCHaDTK8Q9CfxCZmsVthfQ8/dRlsJIFzKZHQyj@lists.infradead.org
X-Gm-Message-State: AB4q+uFfccfrZMDOE3CedIqh8hcaichGBHole1DE3rmFTmTGwolsvfMq
	pjPzATLqk9EM9V/Z3XAW2vlldTao93oQmCZ1iZY0HgaTB6SbmPs0ktqD
X-Gm-Gg: AZFdTZffPU2hw2IstbgmCcyboMn7yeEfhZDJM3XJHHJ4UGIbxZGIOhaTLQIM9UyIkWr
	v7OyRlNuCuYO3X4KuPRspHnKaqbFiCsMoI32u8wk/EO8nlSRUUCIICW0hjEf7jWmO3oBJsFQCGt
	RYtaCHJIHM/5iQxxMSgBYCaTtDlVDOrKuv6iK6RIH+kG+J6UeLa4aNuXjk9rKnpfmQB3Po1ZBcq
	rekS2HQ0BCw7cN4lZyWouRmmREuiOykw8a2dbGsPU4xOVtxsiokdXF3YexX7ayqP9V9QI75q9S/
	VdanUWt2eTQ5RewBBC4YVoCNUxRadP4ZmAXIFu5ERq+L9uENL0ARBl9IQpqgokD7ZVmprzmDP0Q
	Da2Wk/vk+Cy/xPXKIR5fO68PZZcT6nTWg+X4hG66xcfESEEyg+UmfgwP3ji3SM0f1mcRaISi8Lu
	aLFcjg317t/LXATWtsZk7e1Ii8oNMcuifFT9gZgJIYHZP9PhOllwXf8KxQfwrwRvSx8+z+XhWDT
	yCJv/1/u0ZhZieptWviMhLBNjbUd6F0YzWWA59DlEZZSC1CkBWv54VgKb4b3nalDrSSH7gfNUqr
	U/52NiiHH7eJDiVoBjpy0siPacpvyxaBeS/rMYs+9/7BC9rWmNk8SRDt9u7kHDpJ7/NoZdQaKwK
	zPBcZmvsr8v4LO1FNa0U2Kfw=
X-Received: by 2002:a05:6820:f027:b0:70e:1dd8:6695 with SMTP id 006d021491bc7-72ec79b0ce3mr3698560eaf.37.1797790588946;
        Sun, 20 Dec 2026 10:16:28 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm2761934a34.9.2026.12.20.10.16.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 10:16:28 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: David Laight <david.laight.linux@gmail.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the STXR fail
Date: Sun, 20 Dec 2026 19:16:21 +0100
Message-ID: <20261220181623.52440-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
References: <20261214203940.36943-1-od.bjerke@gmail.com> <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_101630_090797_A8C10720 
X-CRM114-Status: GOOD (  10.49  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Masami,

On Fri, 18 Dec 2026 10:36:54 +0900, "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> Thanks for reporting! However, I think there is a limitation to check this
> LDXR/STXR in the kernel. I'd rather like just documenting this limitation
> and improving the user space tool.

I see, thanks for looking into it. Without function boundaries, a check
in the kernel could only guess where a sequence starts and ends, so
documenting the limitation makes sense.

Odin

