Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFF2606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qGMdKqQf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i09e71XU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=; b=qGMdKqQfIRQHHkWnqo1k3Uu+kl
	jOME/XVA7W85zI1td+0UQYcX0BjRFhC2HN4OYpJewYS+9LVmele33mLwH7/rrP9cqitZRRvyd7PAn
	QGQ+i7btwKHQ5x50iwHYkuXEm+z3m//18pGIjuBJ/JkuINn8CJ0xxmeyVGqf0Ks/mM5gYGo7BV2eS
	gE059yidIxi4RhpAkc6cm6zfCHmEXgy4BJPVbiR2ryKd72mszyeQQ7TXJpZlIsn5W9njhVqNES+7G
	9JLmXcnsy6polSvWj6HuIZ0hoj+8vVS+zdQaszfEIXsQ7L/Wk5E/NKo3blJQMtx5LHPYWxndVD9SX
	ipgPzNHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqIf-0000000H5i1-23Uy;
	Fri, 11 Dec 2026 02:23:57 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqId-0000000H5he-2Bnb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:23:56 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso392027c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955834; x=1797560634; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=i09e71XUMaIhaehwu7O7w4IYC3hzEsz8pNoevGneHyktyCKNXrLPXZ9W1hoQ0iOESQ
         3EQ5VHyVtRyCOaJ6XvKnV8GUWwE8YbwSSU6h2f/00CkgdYlVmatCESskO66NXtx0qJDI
         72UmJ8+p9CAdR7p94BA8L0rILeJMdd0t8Wf6zUgkXju/t/v7Ot4o0lSAdBVBdFhI9ZGp
         pyVqz+KXRS6olFeGZ+PbR8aDN0qLBlxktGrfKV0ca8XfsdhDsBpKUpYh7VlKBcZfNnDS
         DwwTuNHZWxNhv+xSsSpVo9wpa3P/wqjr07XjpgwbkjfT7zODq5UNnkA/u0TIFaGRmuS+
         AvCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955834; x=1797560634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=B9LQIBfM8+CfGDALsobg7ulYbztuZp4PCG8ZrUQHJWtETwxJXcHa9g8u6du480K+BA
         QyYzD4mOirYk9wHq5KBAZzWvJSu4NFz867C7Qv3FQkKRa2O/ARvB82OZbnFik86VRnwx
         X49k7M1m/DHpMAbMWI5w7Ca1xXSxrvyqGXsXeNBY10/FYKackpTD6ldLB33N6hiPaQZ9
         JARNz9vJUtqdxVc3N/TQepUfTRTJiKJ+RYxNGGPY/VEXCwa1pXGtUhjzGWq12TQGv/AN
         BEi/+lDokdR1foHLzPwIoNp4Dwu70i2aS8tDgCFj2NDQNbGIYv3efC7vCD3Z2oJqcOfv
         sCJA==
X-Forwarded-Encrypted: i=1; AL+hErFRKPlt95rpXM7ZDIyMiHhDLNGRNWFtnrOVQgtaU0usMN72EUwzCpfvTPZNHFCmLQnCubGI6Mq3jbvGl7lSOrVv@lists.infradead.org
X-Gm-Message-State: APuU4Z9whm7puiNg4727kX5ZiXK4+Mrq4AZQ+58Kze8LU5oQup+N2HUw
	MpuWsQ6sWDeG7RRJZ+QapdzBPWVDeZkoOfCqbjy+5Gh7A9kiuy1OjJv4
X-Gm-Gg: AZFdTZdbkIvmgYZ736GDRjJXQL7Fcf4kEpUXyMrHFJbYMkR4cjjFOrRuK4N1KpBd5jZ
	qP0IwaRF+zWbKiUYHk1eO7lBiJ1LD1ChdhR/hWx+2TBsjleCFhT3ZB9r/6JpcQY1C0VXMvI4muu
	3/70uMry5CdIrp92U0IgNauAFjeMUkyiVgTTtITuSh0Ss1zYTvL4Jn/SsfddcEQfQ9JMJSuzkXw
	w5OudH+st8RU7xLVYfjWw8YeMNK7D/0tm6xRWpM/dY7WnoOnu1taN/mPUQYwYNTaVlWJn3Q3zqQ
	N4F7YU8Am7Ehlz/K5rxoNeZ4VChL8aQuPlPlMkJepFqcqzZaHnXfn1OQD5DDCDvsxUVGn0BKoQN
	aUqK42Z7mvozsKvZaEgFOm3KvsXQ/CvAq2AFeCTwP+lG3wVU/2faxH0MNDNJCBx9SkUI+Aq+lox
	ii78SGyav9TFs3Ttn0xKlmJWiIB/PRE13mg98cpyFO0R4nDTF+a1sy46vlA3k/9jvAIUuJNe8ki
	APbv6lnVqsYBpa9EDxlh8BDNefDcMnKEl/OTOQl265O0OwrLEYKhuRjo7pRoIXSkGhqa/cI2poX
	GlNQ7xg3qgJAnZFSfDazyk1kmiYp5ReAdJ1XJvZ00QDTLwII
X-Received: by 2002:a05:701b:4189:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b614db0101mr1405580c88.16.1796955833955;
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 0/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:25 +0530
Message-ID: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_182355_567063_476975E9 
X-CRM114-Status: GOOD (  11.74  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This adds a root-only, read-only NVMEM provider for the AST2600 OTP data
region, for BMC bring-up diagnostics. It does not program fuses. The
binding patch also describes the SBC's NVMEM-provider role.

Changes since v4, addressing Andrew's review:
- Use readl_poll_timeout(), delaying 1 us only after issuing a command.
- Reject odd pair addresses and validate spans next to the read loop.
- Take the mutex during init; add __guarded_by()/__must_hold() and opt
  in to context analysis.
- Inline the single-use init helper and check the failure latch before
  every controller operation.
- Use devm_kzalloc_obj(); drop the runtime SEC00 relock readback.
- Replace the per-read SEC54 check with a probe-time NVMEM keepout over
  the larger of the CONF0 and SEC54 prefixes. The binding is unchanged.

The driver never writes SEC54 and assumes it does not change while the
provider is registered. The core returns zeros for the keepout without
reading the controller. I have not measured how the controller responds
to a read inside the protected range.

Two questions:
1. Neal: CONF0[21:16] is in 128-byte units per ASPEED's U-Boot otp.c,
   but I found no source for the unit of SEC54[5:0]. The driver assumes
   the same unit, a prefix starting at offset 0, and no change after
   probe. Is that correct?
2. Neal, Andrew: U-Boot's "otp pb" allows words 0-15 when a secure region
   is set, but this keepout starts at offset 0, so those 64 bytes read
   as zeros. I chose that conservatively. Can the header be read safely,
   and should the keepout start after it?

Testing:
- Both patches apply to the base and reverse cleanly.
- Host tests with simulated MMIO and UBSan passed: 8192 CONF0/SEC54
  cases, keepout filler, boundary splits, invalid spans and timeout
  latching.
- checkpatch: binding clean; driver has the new-file reminder and two
  parser warnings on __guarded_by(), which this checkpatch does not know.
- ARM W=1 zImage build passed. Clang 23.1.8 with context analysis built
  only nvmem-aspeed-otp.o with no warnings; the full kernel was not
  built with Clang.
- On B650D4U (AST2600 A3) v5 passed repeated, cross-pair and final-pair
  reads, 40 concurrent reads, and a 12-byte comparison with a saved
  vendor-derived reference.
- Not tested: nonzero SEC54 at probe, protected-read response, and a
  real controller timeout.

Previous revision and review:
https://lore.kernel.org/all/20261127025817.20090-1-prasanth.padarthi10@gmail.com/

ASPEED hardware clarification:
https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

AI assistance was used for driver revisions & validation tooling. Patch
text & Hardware tests were run by the submitter.

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
  nvmem: aspeed: Add read-only AST2600 OTP support

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

