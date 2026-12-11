Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F305D606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iurM6Zzd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvrkCxN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=; b=iurM6ZzdmIltTz1s6nsqowThUd
	Omc90VfWXkzPjDoYhgl4BgJmbK+ixnUoBiuEy+9ylNl1LXtVWOZsBUF/7/FkWPMHiS3FYAUrq8ous
	yOkKR9G99xFvgEKjy/Q9vhrrlftPErnOZrO4Kbk3TwEV+EOpJ2fIsL1vdCd9rsGdK2+7HiWvMJp/F
	FL7GmpiyXTj8q91fLkZKEtv7UM+CnlnEAU3EFqOuTL3auIyhvVKw3MzBo9A4M7AUo2mVFbA0IHGGi
	ebUtlr6B8eF5dlODQtSW8KWo1vImVQPRQMv07TGxvI7arC6aeqKNknCp1z6jSSLsK1X3FQenydDMZ
	naSEHWng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxtX-00000000Qih-1pNv;
	Fri, 11 Dec 2026 10:30:31 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxtU-00000000Qi0-2gQ5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:30:29 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8dfe501002eso455397b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985027; x=1797589827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=nvrkCxN1kAp6/NP7XztUP2S+dFj9SvY1EzQnli0L0eRG2HNiAPc85RNHa53Xo71yX2
         sDxO2cXwPkSZujtuBCoCZvtFpuijzjO/4UOjBO0E/yFk21hST58i+AmpviqX9FJIOrIS
         FtKi3YZ1+KxUAIvO3cIEIsUEFnGSrghHM38RaboHDma6Es4lXqXzKLe0Gl3cs5r8noFk
         OY298hphxugmQhJ5bSSHGiPN2222pG7Q653yCgsgd+gURUlXGqhZbm4ezpf0MdVWp3b2
         4ecPbtyPE8rwGUF5rxWpqh9V2y2OCcFlvWvIzksL//QmJ9QJhFNH+KYq1/STh1W/c9vn
         1wfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985027; x=1797589827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=T61uwgdd5fvAZzTi6oHplGQJ3Gqr6tmga2RtvVWOT+TWnBNqBGPCp1hsyehRiKWeTa
         0y3m0O8cTtzJ5wKehWL+Q64mgol9Img7fly4ZXRqsZdhEjyLokgRK4fYbsn3hl9JpEV1
         JEoeLJMOO7J8B/KKFxN4KMDdxps1wrhl7vNhqdZnfH9TJxmXLE4+e0z89vh1b6kO7t2g
         yK07g03LGwJNYeifxWKHTzCy/YUtWWYiIGVSqPQR2Jif5Dagrij5tCP2ES5PcAzZhVlX
         C0UvAvT2z95k+q4zNjctb3EoBt7qJKuTKlYiQWJmhHmxHOKdHL/rRbTMIDPEQ4kFZGX4
         TLYA==
X-Forwarded-Encrypted: i=1; AL+hErHoDzLjpXEDC+a4pea0aCXM6NLS1ox+xPT0/dbIgppDyFMBLDtHFk182a6YnJhPk7eNAfFrKWzGPoHY07z//0Vc@lists.infradead.org
X-Gm-Message-State: AB4q+uGa9iqQacn3tYfUcOUMzrDAIJOT63MhkCRU4V3eyBCKWyL16BQa
	I61Dxt8WXoqSIV7MKPosNI+tLlYszMHjYZSmTGszlnmi3/wUM1sl3RkG
X-Gm-Gg: AZFdTZc4yiYA9RCr3RrcZPIAl2kjMbQIdwjn8N7KCMV/mKvir7X/+SIvsy2qZfq4kSR
	7sNfpMNMUeeMWwRFcb3Sgf8Twe541DIHUu6lpi0vVQ9nODPqbcqZsZebeB90JPI0Z+mccG/nJwc
	Al3D67NIJSQIW/btTsv8h2ogcq8CJo68NLqnx1lHlohV3uTIuHjrrXmz8r0resPy6z3wNSPejo2
	q1cWHbd2W52jzu8Kzy4eDcyuUpfr5ejcVVhntoGaEuZNTU3CC5QmEVWUHIBNohtaoI8CtSFLJqh
	Rndetp58qvR1SGNdIIpLvo1etcSMEIUNFYisaBPavEBwc1LZ0b4moRdn2FhbbUY9Gx/t3Tfj5u/
	qft0QEfgK1gy8vV6wBzZEULnU2xPvBTHMhSDPIMYgP1kbtN8fA9xr670YQX4Q+iZSiCkzxyOz0u
	ebOG6EK2eO2cwXAsanG01CTBJoUkuqPAivX7S75ituIaAWH1ykMyhOSv7z6Qig59MphKu2R4vfw
	Pj+sfGPhC3Wpri1WydNbetLXyn9NM/hd/sm8IFL8XqN9uaW4O7biZ27HRzvaF3ooeIM4H1piHtV
	kvoqZDOXDSQ7waZQ+xlxv7hOyz2o6esNgV1IZzTyqZ05bRavpS6qwY6Iaf4c8gfe9FE0CQAhg/F
	JZj5WauqlPgi/a2Wlz4qfJVUsr8ekJvrBHhyKqv9Lc1OgSw==
X-Received: by 2002:a17:90b:4ad2:b0:3b3:fe22:2745 with SMTP id 98e67ed59e1d1-3b8ba80dcecmr1890612a91.45.1796985027345;
        Fri, 11 Dec 2026 02:30:27 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:26 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:19 +0800
Message-ID: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023028_675693_B4BDCE5D 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1232 +++++++++++++++++
 3 files changed, 1234 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0


