Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C127606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dSl1ylSN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFNhau+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RQ4Rsu9od2r8dG1MIj2reeXon+39jQOJ6RtvLgNEB3I=; b=dSl1ylSN+g6Qf9gTBlPdqeJvry
	NtzoWDfRWDz6BfqQ4LIwKq6TZSX9AoFivUgW4BqRqp+7h9c+XDjHSYIOmWqQlN1pRX24d7an3e/Xn
	PNt2jHHV4P4mwbTm1TekWn11TqQZwXxG79a7NujQ5pm2vFWlmqTh2WHBNDt+s/KZDkyaE/MgfOAaV
	PZfve/b6Z5TVStqXbPtxzxCeFv9RdKrQmLlf6Z2TAkMhY3ocgrZKavS5mmskToeUCL34ymdtuPEgZ
	yEUf5DpF+5IiKK204o20rt7yqNb6J2RZvaJpCj8NcHAjwF2tHtBnlvA0DVBHZDv6LAgyifskAbnoA
	GW7o+amA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4e-0000000AMrj-3J1M;
	Tue, 15 Dec 2026 11:52:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4b-0000000AMoc-2k45
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:52:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68AFA45340;
	Tue, 15 Dec 2026 11:52:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335521;
	b=aluqWNkFQSRUHi8wO1mnrdSmGL8/kZWdsQ1Wn2SpOzdyarXBUKyjMguUBaADQHvYs4tR
	 Pu9XyEdz5Bfl0eWqiWjNYp32kJ2AEj2fgMwjJxbZX81Y/mPn7UJYCek9LATuyn+EKMZU1
	 5ANXbDcw9jTjWwyI0J+FwFFnDtsLWatGvAXHvKC2PEtmprNv+UW3Vu5+iYulTC3L2JtXE
	 oour2l2h0kjXP+yAriJOL0RPc5CrcJe1Y/6D9qXk/WXH792kcnCyt5F++rfi/kXMKhFVG
	 DGrLh/F4JWidpc722TAQKmpzMI8Jcf7gN6VEdqoMj+/WwhP9YfrK/v0K7gkWbn1CQfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQ4Rsu9od2r8dG1MIj2reeXon+39jQOJ6RtvLgNEB3I=;
	b=I853LugHA9xwRrM97simkdQdVQql/PIaq1sgk2dnUFIi+l/9is+O0ssIGXI5Vi5JlTF6
	 EnbOsLB2OA43LF47eAPPmkV5OfTJJ6aUxrp6VrP/qq+l+gEu60s5vc+tIjEYxrgWye31+
	 zTAYbHveTfm/8ICOS8pGIC8d6HoEBzPe9orRB+pXuVBjsNKSw4oJXG+shnWUUwtcNl8kg
	 UZ3YzR9EmfTLZMjz92pxfyyqyVsyo8JcnAcIdbXVEqE0yjjMey7YKvRhaP73NFxOroXUK
	 DLVtm4bOznTbKvcvRf3E3EkFtlqFOgkQPrFBA1ufCb2vkV8dkx1+nqW0OvteWdP+LhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 195FA1F0156F;
	Tue, 15 Dec 2026 11:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335521;
	bh=RQ4Rsu9od2r8dG1MIj2reeXon+39jQOJ6RtvLgNEB3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dFNhau+Xdz8NFeutz9Af87bcIlvSVJgONZ10LHoFRMW4Fnv6MVsoWKHyQu+bSyV8U
	 Jh1Roh8bSAylW0d/rSZlpt8+snwAtJ6FCUPC7H+qnHG/NGuFOM5T4EiPd9ZiGoli0h
	 eS/YKk8d+YRDIN0CS38j7orQOIp1EfM4+iZhimkNHD8h1/sme6NMCxgMM47Bo7I1Ts
	 QXq0fIzaf0M6JFQOn/BEa6D34hz4kovlo8XOc9c/3PQiugnjcnncFhTBO8sLWWuNOr
	 Ov5W3JEEVagOCOdVkAQoioT4UiSsl5mRva4AJ+zue30ibn4KLW0rldM3+weMTZOCSs
	 IfD/3FYN2L4+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F81A54100;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:45 +0200
Subject: [PATCH v3 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-s32n79-mru-msi-v3-6-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: echanude@redhat.com, imx@lists.linux.dev, devicetree@vger.kernel.org, 
 NXP S32 Linux Team <s32@nxp.com>, eballetb@redhat.com, 
 Fabio Estevam <festevam@gmail.com>, clizzi@redhat.com, 
 linux-arm-kernel@lists.infradead.org, ghennadi.procopciuc@oss.nxp.com, 
 Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org, 
 aruizrui@redhat.com, Pengutronix Kernel Team <kernel@pengutronix.de>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=1191;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=eHJ8+FUSP723+qfbElDPyerM+cFEnMYhBQNQOp5xpeE=;
 b=X9rXtX6k/sWbI/tUkzjvQwckIt2NOQMhSt372Jig+pbDoIDsmpD2P5BK1fgc1HyBQqDIG8SH4
 Bt0k9YgYK7IAfH1nUn41DyeLBw8+tlq7O0Wr4uUu9kM4amlQdRZPK5h
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Enable the MRU MSI controller and its eight MRU instances on the
S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
index 897ba24ac03a..1a679079c0ed 100644
--- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
+++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
@@ -47,6 +47,42 @@ &irqsteer_coss {
 	status = "okay";
 };
 
+&mru_msi {
+	status = "okay";
+
+	mailbox@0 {
+		status = "okay";
+	};
+
+	mailbox@40000 {
+		status = "okay";
+	};
+
+	mailbox@80000 {
+		status = "okay";
+	};
+
+	mailbox@c0000 {
+		status = "okay";
+	};
+
+	mailbox@1000000 {
+		status = "okay";
+	};
+
+	mailbox@1040000 {
+		status = "okay";
+	};
+
+	mailbox@1080000 {
+		status = "okay";
+	};
+
+	mailbox@10c0000 {
+		status = "okay";
+	};
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.43.0



