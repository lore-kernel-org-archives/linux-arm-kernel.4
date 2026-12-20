Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CCA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 17:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KvEZdIBV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYaHY0P3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=; b=KvEZdIBVpiHf5h
	ffbHLbAW1nkhifmXNu/5DZHrLGKqBP8KrOc6ayQMaY5Tq2HBry86Jotv0BXtBolKoMGJk0jlSDsMH
	IWkxxyR+8NucYMXN6MzO4t+OZp+GMNemJ4N91/i9ED8+5ZE7+r1TW4DsVRGrjDVKl86+MIivwrV8P
	aAtaVPq+eFM2UShUX1pmVIftOOh96OXDQ9rFa/ZHw6pORX0ciiaw0E/bOfnjUclcdx7/i86Iu4HXJ
	4+LtSwufPqzx7jtpiu81HXpaYjzNtew4tzxWbQodRTqJjAVtGiyK0LAgSYkaJhDYXRVWjI714M6uW
	3hAaPQge5yWVug68V/zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfL3N-00000006d5q-2Rx2;
	Sun, 20 Dec 2026 17:50:37 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfL3L-00000006d5S-0nfL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 17:50:36 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-8654b652538so2250261a34.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 09:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797789034; x=1798393834; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
        b=eYaHY0P36151gBycWCgkVSvdmxq7UyPCq3S0WKVa3OqOGX+6KlM3GXrfhzI/GYv1E6
         CknBVCzMoK0NV5HdwEaZzjF2cr6BpflceK5Eht+G08kd8Ya7ZpSWjH5Py6XrIdS/PXE0
         /sTINGPCxPPeE7iATjP2D/zPecwdQL1rYKtWGx5nO+uc+LSdjRMrlA56oTO3IxV8h/tZ
         AJYU5xQnBmc68nZOujm0X0b3ti/8CEeW91UBnJDFIBOSce17OT6bR4chFNnTgXi6oPCm
         cPnGYBgqYMTq7G0QeJb8e2PeoS5QBucn8KtClFemigpwIBqiZ8qIiCZ/muNiyFTAYUn4
         sYTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797789034; x=1798393834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
        b=zkxgEHnRT8EWe5ptAkD3R103EL12C1sJg5xXtJk+/3y8YyIEtd/jBFTIyEjzOhwIK+
         z7AxyUNT5G9QUrKw8TOn3SkxGCPClEWwds4FvKELzNZ9+hWsSNUeerXDF6DExTNkSkrR
         nqnW0JVYXoeGTS/53ZlwS/U4xqrfJBKvpJFCCVB/l++kF+RhrtJXvfdgjsmJ1AZUuq0j
         Y+gE2PvKmEUbPoKevu04R+t1FxiZaOSYWVzaaY2zpbUl0RuhjM32iRFmdfwSflxxzhuN
         yMEPgZ1cV9g0kTzqjKuLEO98UHaxcP+TpfrpSZv8R8FsvhkH77OvmE3IhB+DEMivHT0x
         Cb3A==
X-Forwarded-Encrypted: i=1; AL+hErEgvc2cQhYrHbvxL41XZg1RVA61bd5c8hFYzP3Y7X5mKFsSLq47yzBe4XGvIt72sfFt1PmIGCMcF73BxklBvp7R@lists.infradead.org
X-Gm-Message-State: AB4q+uG2Za598ruSaBK6rVnMZ0VqjwvsgmaZWACAUbZ2DqBC2a2pagRO
	1KrTjot4vt/9kZVgZ9SfAOh8uwETlVkWWcZ44ViB6co+b9O9sSTQ5IcN
X-Gm-Gg: AZFdTZfkDq4nkmwLFRYTpUO/Iy+qooX4SqUzbT0H6AHbqQLP0CfUFXM/bulY8miQ1W4
	GEqgavpWdv/ntL/ZS8vGhXTIdQLiPoyj1gnAc0bCj/+4sDUnF91is3ZrH3mSR+RSPTlYNTK3LdZ
	9ZL2N7f1sKDItQNKH/cFGfK8c1sN0siyNItDAOA2+ywM3t7fzCeEUcfwaj/OhlpnQtBFBNX5BZD
	8zLLXVWi9Dou5Qf5s20BWGEX/wB0CvJHdaSxq0dYiXgIp8bEW9LGQDx1oerAJNy0k6X5O3LXjuk
	MrPvPAShddsvI40pqG/+7yABJf31sd6WpwcLbSHVC5Dv1XJBxjf/gKGncWSh3xCgUvJQwYXVq2Y
	uL0X5pVr6LQ4OfVAFw7feXN48rAd4lqn07GzQ+HMML6MXq9yN2ejFWWV4Zmdn35T1Gpd815lD3F
	+8gx1ViaYaJ5DL/vIpfE1e+rxoMDagtcs2uTdl1YffW+V67GG1Yn0RyhkE5BaKrgpl2+i0kpn76
	+Q4GpVFybrNdUO2PySQtfUnFdRZOcQCp1E/KzZ6GElacTqn7zfJf1YyxSYi3iR8H0rHbXX2CsnV
	M7kmLyzYwah85/Rp8h+XoTpf61ZwpyrYjX9ptXr7QRUWqIK1NP0WHi5Y3MZaqACnbcVq4M5Yh5O
	gwHjvcse5wC7+s5P9DmwACnsuHV3981i9o1jjiiS9WmU=
X-Received: by 2002:a9d:65c8:0:b0:866:61fa:ec0a with SMTP id 46e09a7af769-86661faee91mr1317411a34.12.1797789033735;
        Sun, 20 Dec 2026 09:50:33 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86666d21a8bsm1164256a34.16.2026.12.20.09.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 09:50:33 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Sun, 20 Dec 2026 18:50:17 +0100
Message-ID: <20261220175027.44518-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
References: <20261214184053.7427-1-od.bjerke@gmail.com> <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_095035_255416_E2775529 
X-CRM114-Status: UNSURE (   8.06  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Masami,

On Fri, 18 Dec 2026 11:38:25 +0900, "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> Nit: maybe the flag should be cleaned in simulate-insn.c instead of uprobe
> handler. (Then it can fix kprobes too)

Agreed, and v2 [1] does that: it resets BTYPE in the simulate_*()
handlers in simulate-insn.c, so kprobes is covered too. Sorry, I
should have replied here with a link to it when I sent it.

[1] https://lore.kernel.org/all/20261215104727.74721-1-od.bjerke@gmail.com/

Odin

