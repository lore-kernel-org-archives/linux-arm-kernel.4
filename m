Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE46C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m5cUezWz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcANMeIy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=; b=m5cUezWz5ZUMipWggvEUigQ3ki
	D0vcuxk+PC95gqWbkYk8PDikB72w8VOWdo27Jcrkojgz8tvP0nBZ6UOWdnlMhuBOQ9OyP29NpOrwz
	/czKGCouhl+I4qf/YfbS/3hhdHNQLZGbN84zwCqGADbDLrcqcREgCBchmp1YRlRt7jcLijRajRz9k
	Tr3mv2nteLixkF0MaKyBKdrZpJ/TiKtdFtSL64Dhru9GVCtTwtOoGZpfxBttWvKSnRHQdON3+zSPH
	9oepsZcPRtcYnUEc+AT518fOCUInrGwUhSHq8Ig60roOZKQlDpQfAkOa/ZTNW8h+OOqLcezgZEWrt
	21y40rIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVyP-000000003X6-3oRZ;
	Sat, 26 Dec 2026 17:54:29 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVyM-000000003Wn-2Br4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 17:54:28 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7995049eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 09:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307665; x=1798912465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=XcANMeIyo7B7RXMPrGmAxUE5zg8t9NHItwZ5RHmSZM2XvQDbsDwBXQ8F2b6otm48Ds
         ski1YmOsACWV4+4OmPJQtijxZR1L3J4mi5KBUojmlMZfWfk4bWsKbN/APg1nw+eOQP4O
         GnGfckHhZf7hoiMtFuHSwk1uBYezOp+wxw5hLOGqIMozRnbqvH8Fgm3ZQUDLoxKjcjhH
         D9OiHfaoouzEMYJMB4LJO72X7F4wrwU+iae2LeZXV+PASf6rW2Hq3mAvIDbnrFhUtUlY
         7rNfLNkE4jM3Lc3KpJGmfqw/J9W4LTh3Z8vIHCaS9Z39uze7An+bg8+vuKZlnks5Uen6
         EKdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307665; x=1798912465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=2HQ/6aDD+GC+9Z+7iSAzvIQQ3gyPgN1136+OeDxwOW4v8tbvoVdC+Y5rZ9k/9FM1N/
         c2KVzNw13wiNXAAfS2AeNHIzt04+C8Ykglx16S/gCkNQ1ccteqP9wQ4P1QRSgG0ECHO8
         UC3bAK+atxE01FKhOREe6UsNwgo/WgczrAH1EMSBSlEyojB00mOVGM5dKHHIoEAlJe+R
         znWHEd6VKOiJxqlyNBczOry1rrBiYxlx+TJKTDD+VdHd9qc5kHYvTcjd45NZ1/Btp9zm
         hFyRJKR1wfaa2Q/J+mfyVSG3jBHO9IbfwihdaWOXfaN2Xhd1/3JR76Ux//Tq8q6AXSYu
         RuLA==
X-Forwarded-Encrypted: i=1; AL+hErFtlF5hMSVUOG9hlPL9RP6ZNwoyYwEM65gPpeT0KO4wIl8rOZsL5IlcWdACp3+Sek8O1QWGjOmtMX02lBNnMzfR@lists.infradead.org
X-Gm-Message-State: AB4q+uGkfHt921yAD+GJUccOHQPF9wKX4bnv6QXxDOJsZ6gNgu+mi7AA
	LDXCkuNh5e2hdsoNhOSDoIbe1Hmy5TrSayO48Xmmhu6aJ3jxan/MfHGU
X-Gm-Gg: AZFdTZdi8I8W0svCHL16qyRSgGx71MsS5vClI5Cu4AhexDCV53mN4re/yxkgvNPTyUz
	78tcj1yNLNjjICy2nkN6clbvtXR0aC9/f+QPV8L+lpYZgrl5ugLYTZPkW95LyONY2NW3N56yxIl
	OD0CbUmvOR1vk29Hhk3qwHyUWTK6TcWj3RwYncGE0YPGOYHO1Qp7cwXdVX916MPc3Q1A0z/mtU4
	YQud5piG121m9CZ9b6BA9m7ZgTksWANj5D/RWM8oEvMvYnszPOhU1yefwy25PvUcD4NWDWrlzAX
	ab7EQw5m+sJtPfPnQZspVAfX1upZUIApGZm45vrXkCXG6A6PEj6c8u5VQlvmdPKMw7qExTELbir
	4d0rj7DsYJnT5bVuf5UbJ8kRs0QNmpFRG8tg0Xmc9Vl9i9Pl15/HxYMwn1Xx4yaR3V/DsaXmMPU
	D6EOakdiJ+i6vY/yVij/+7FROudbvMwzsXnPUZOD8LpqDq6T4X2zEwW8LUCdKzubJmNPThcK7Br
	8lUWtXLz5GC+qMUOD+PH1fiR7KsqSgiYaULSkbRdY3ngWUhRR8bOEJAqWK0LpRK/35cfgX3DOve
	A5Zrr/uQ06VxG+vDpU+72TePpTUt3wQbmKZksL9KSbZpU0O2Pb+ZVG6V9l7a3/FBmHvMfkn35Cp
	PvNcBvtT3qRbmL7blloqErTlvQvF9QkrVHIFZW5OGd7hlUHtY
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr23379307eec.2.1798307665114;
        Sat, 26 Dec 2026 09:54:25 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:24 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT 0/2] arm64: KVM support for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:57 +0530
Message-ID: <cover.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_095426_846644_CBEA51E1 
X-CRM114-Status: UNSURE (   9.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

KVM support for M3, base M4, A18 Pro and M5 Pro got merged in 7.4 [1].
That series had only the machines which were available for testing, so M4
Pro, M4 Max and base M5 are still missing, and now their device trees got
merged for 7.5. This series adds them in the same way.

Both patches are touching only the arm64 architecture code. The series is
based on v7.4 and it also applies on current master of Linus.

M5 Max is left out for now as its device tree is not there yet.

[1] https://lore.kernel.org/r/20261021-apple-m3-m4-kvm-v2-0-04905152cc2a@gmail.com

Aryan Sinha (2):
  arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
  arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5

 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 arch/arm64/kernel/cpu_errata.c   |  6 ++++++
 arch/arm64/kernel/cpufeature.c   |  6 ++++++
 3 files changed, 28 insertions(+)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.46.0


