Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99186606A688
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dMLuY56o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXKVIoo8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=; b=dMLuY56oqqjsFM4u5r3F63AUcF
	/++YRGflB8dUYQJ+ukdfBIn9xH/vlmJWVxIMtZoBSVBDyGClnIVpfcGnAlfjr9yxDzITm8AeUpHcj
	BNAHiyKX2PIxgz/SAWdzx7nkqUwqBA5PXflwudtwGkZPFPizDwhqP8TGuAm3N3VrmlRxRqaEFvKj1
	LkVviCIu0Krn8mddot9BcvNfzO0eCWWCeSyWRfx3ZE6sBHWonD502cZkiRPXOc41jtt8HqZdSvouN
	krz6Od10iXeAVt2SVHSDb6cdWBr7RoeTbg9PDG7R0zo7EZXwOfBtB7KsikpL/x+f2a+DIX1xwMJRT
	/KzMq9rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Cx-00000008GLq-2ONP;
	Mon, 14 Dec 2026 16:47:27 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Cn-00000008GFF-2BNo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:47:18 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38a2dca7d39so908483eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266836; x=1797871636; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
        b=DXKVIoo8va6ztGmh9EZH+UW+Caih1vnx97IuhOFH46zhN3+WNqr+YmacxVeq/dbQCL
         wYIZognrYhqSWV8u1Q/qzFJuDOPul4BZWnOE0m0g1A0SSO64cS/JG9KIVgkEFNo2fnat
         8k5C5sTJyN+ntWpTM68f5Ullwx23gtlL2tBneDffJi93bYr/PF46gYBpYqz5r14O3QIa
         G03r/+bZ1ghCwk+Qa4knvMJbYo6afCCh5lx1vWCMmoStbpTJW5OpMorTZ7e6LOGPO+yl
         FJesIxqALfGvUt70BlOnOwcajHUpTlr1m2O45fq9taMMlcBuok9swCKS71NRyd3KU5+G
         FxAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266836; x=1797871636;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
        b=r+jLij03RqkfKJU0WEnwG/2dXlOuFjtjVz2fcxmykZg9bg4713dgDTndIryjukMonf
         f8YHAReDMjOgeMiUzxgx8VwS6wF8r/NmIPbowobmzeUJx8ZR3wIzW+TJVqfRF4VqUczh
         maNJ5aqASBR8xXkzzVHQTk5JFIw4lTDiismrF0RnVn5t/UfPRMPi/efxGYBelAIAR7nQ
         8kGCYtbXY46lgn2r9YuifUIjzCuA9hN6dcjtMkGmiwhLMfpU0zhpLMdiV2aZpCnV49xF
         0dPpLiw/WB5G9nyfxV83/G4OrWXrmqX1h4IMnfK2fT8D39tPQJqQ5U4ndXJfmNJL9krO
         zy2A==
X-Forwarded-Encrypted: i=1; AL+hErGQuFFXXJN/9+4Oc7thfjWdzfwnat5wzOG75RVed43kl3E5XmPtg6J55wvNy98zGDAY2pEXFKLvPh1ZltiJX2lS@lists.infradead.org
X-Gm-Message-State: AB4q+uGN9a4Du345cVW7Z2O7jNYYBKS+6ANIVmA+1XwDhtt/kvAYhwT3
	bYlNCGsxdsiSWdeB3blRhfj3l0V4pi9dJH3xlJLBAa5qlIktTi0vFyY5OsGlxta0
X-Gm-Gg: AZFdTZdn+rdUsURCKeUysTQ1NQy9dI7fCtZPlhM0uMJX3bxRs1NGAjwawjSwJneG6Yw
	FDEfRpkY92rSyYfoofIUVJ2VpuSsRstKklts9OQskB/LixNsUrugJHwIERu+s3BSZ/U/2cGG2fA
	jxpD+JM9kgRW/PMQq4HLmKXB850dAwQCByQw9u5dADMBlIJluX3dpPeXXQ39YsRztZke9CGY5eQ
	JaE0LUnMYaGfsxp0jnXd63kWRmDsd5SnMIbbFm4Q98ToBHtzWT1K2cw4f5hCKihBBMMPi6cTF4u
	8Lm1rl4XtwFo4OJz5U82dVWhMhhAbQ3ZStHlC+yPqpvXxshpFgeahrQ5ERIAxayQiSkjI8365FJ
	wWdPfvqg09kooP7oDkhQklLl4nFDYDxyPl7fHrfBWunMutdaOFr0ejCqKFhyCKbooK4QrDfPQg2
	7p2XzDL9a2RuMysmy2ywAAggl4RQtWwtnJCIWG/6xo0iAEZB4EwUeZTePaisFJIAHd2LKbHgskM
	UYqtEay5hZMWpu5fYpRKCpx65Ti80dW6E5LeHnYaIbiwUvBGnCwXd/qgi0FGRX0vU9b1cTf5/nF
	YGs5w8Qsd5vXZU7Srv3co2s=
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr6789479eec.19.1797266835863;
        Mon, 14 Dec 2026 08:47:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm32052519eec.4.2026.12.14.08.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:47:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
Date: Mon, 14 Dec 2026 13:47:10 -0300
Message-ID: <20261214164711.300805-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084717_561051_F8EBFB3F 
X-CRM114-Status: UNSURE (   8.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Same test as v1. Include linux/stddef.h before io_uring.h.

arm64 kselftests compile with -I tools/include ahead of the installed
uapi headers. io_uring.h then includes tools/include/linux/types.h,
which does not define __DECLARE_FLEX_ARRAY. That is the build break on
arm64/for-next/selftests. This replaces e2c22fcab26a.

v1: https://lore.kernel.org/all/20261030170046.439736-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  selftests/arm64: GCS must survive io_uring SQPOLL worker exit

 tools/testing/selftests/arm64/gcs/Makefile    |   2 +-
 .../selftests/arm64/gcs/gcs-uring-worker.c    | 256 ++++++++++++++++++
 2 files changed, 257 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c

-- 
2.43.0


