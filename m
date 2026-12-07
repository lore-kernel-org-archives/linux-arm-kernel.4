Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10801606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dregNA/V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkXJozIc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=; b=dregNA/VSabH+ChIjQ5nUsyaEK
	OYGbQ6JLrsAh6iGcdvHiw9xv1m5gFKt1wPqkgNKyZfUN/rh6M/1MXXVbQPNAB2cnyCtgpjUXHicHC
	k4LvuHm/ddBcpgp5mJOKZsyzii73OAvL/dJg5rT/cbyKSi6EhpzpeDCZTceopcfhdVsWbfCFFP/bs
	y6NRAtd+yUhGP8ZQT5zd+6N2g3Rf5ROU6qCHzsjNB8DfmmgIhS20akFDDn+KJ+l4I5OJPnq26QEjO
	Ieruikdck/WOfRqTUZxxVuwHl/pbZZV/WJdj9zIrExMW4jaPizw4T+5COLGkEBU9UQHS8MLXsRIC1
	vE0vmwIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaePv-000000074Nh-3BAO;
	Mon, 07 Dec 2026 19:30:31 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaePq-000000074MO-3NMS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:30:30 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4414425c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671825; x=1797276625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
        b=GkXJozIcQWzX7TbMDrcXHanq4gw6mdobIqt3W7+vJwsdPv6mezTktqTABiQkXpQ6jI
         oQ2qQompiI1fIKWqsWm8T02LjJu9qiEx9e9PVY7hPRECeK2UK82Fc8KYuAMuQVDFrelH
         DMrbIMqnxdlWX0lydQ1c9yc3FX6PBkfTjL0RYBJ53jmm6dON3cIgvBwVm1b+HlB3FikF
         C+BXUzxjgMGtGQBAl5pooDd9CtoScRfZ2W6JtaMYhXUMAV4s7OHNw2gN1sUZgHpChEQE
         xB7XBxbf9P+KAoSp6Q2vuHHWtFzHrGd13B2d5ubGlrJY00kpt0RND/1+E+TD+f6NOwgo
         jtZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671825; x=1797276625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
        b=I2AkInVbT0Qlu5bRh2hIQc8D/zoidbo6hGU543s3hZe/wVJUr8IxNVF+QtwVTNZMDd
         WldpQCJQffXVubsmVnIAHItc+uk3MgguuM1WNR0gSWIQULen13SXa2sDvOSq/DIbWSwC
         gDM1sywLqXSOASNNTWnofJbQc8c8Sa4yyM8POZVv5j5+VySSsmHvtWawj8ebD2PdBsvp
         PsAQ60Ko7DGwJn/nbSiGXiEr56J+x0ZMmOCeiqZAdm/qBYgYHpy6Moqie7oA2AGMKpYi
         +ZkpRvl4WbiEWP1OkiHy180JTLENcYL/Z5h8HycfJ0VNQN6arkqFqzgSo4A1ecJhckd2
         K/hQ==
X-Forwarded-Encrypted: i=1; AL+hErHrazRSz6hub+eq2rKqPVIkvIXOszC+NmLgR0MVvYnb1bTluzzRlWaIXv8AqLMr7rki3a28shUL+wzrNO8+RuXa@lists.infradead.org
X-Gm-Message-State: AB4q+uGVOdKlV1J2GaUcUB794PWVHoP/+KJFRzTRPLnT0Msx2e/PcU1R
	2Q1LmLXVAfXtKmGsWMcZEuOozRP1kmBRnqeCkd3RnA8YYONWAzQ0jb5K
X-Gm-Gg: AZFdTZdTQN8sIfwiJh7xv2xh8+JgFqQT/OPsmO1m2bRVFz/DUjfRf7JYKSZGcJ0Myys
	rtgjpHCiqST6bMxOei9TsIoCbmbBgT9bMnUcSxGls6VX9pQg+hkYk0ZoJEfXK34tquiIL3UOe6U
	Tmth5xT/Z7bRsqjh2VEAqxsRO8G2H6wAOM5cuvNCdj82ijNkFjZ97c0EfOTs7TGXTI9rneTveSL
	woMauz3s87M7wxQTEo6o51IARoQxI3G5oTJQJH9EehyOk4RNGpQOZ+3GLqY9d7+U4Kh50wxhfmg
	japZdE/KHIbkoVi0rF5e1grmp9hS5k/OOQbZI9ZdDeQyGbWhBO/e3EEBTLgYY+bnkVbrNvfWfcM
	/UwBALxfly9NNIQ6bnbyCA7bV5HUltb6nOzPctVlMVnP90cJMEgMZG+bUtYXgfMvA2zg2lS+Uou
	U3q4lfJ3jPt+oh3A7qjKvQ5ngm8KR53OTO6EVSA3pQKnQKVr6CHmhIjsoBULeJgtJMYVr3of4rU
	baPJ6s7Z68gA9Nfg+gIoLTw2/ukgJogEhUrKlj5dTcj3mJUQw++aVs3Fwa9x35Khj6QPYqBuMFK
	HJF6a6jiLx4/YlzDpvFVv7EXCs8SWdAs2xXQfxByMXFxLa7AmR0SUbn/D9UkhrfRZ/24SjUU5KK
	vzCod7AFO9cnzs3ac/zDD+Paf5Xw30xI04PY/qiEptiXj
X-Received: by 2002:a05:693c:41c1:20b0:387:717a:9086 with SMTP id 5a478bee46e88-387717a95a2mr6878245eec.21.1796671824528;
        Mon, 07 Dec 2026 11:30:24 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:86f8:ca5a:e0b8:817c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm48974087eec.14.2026.12.07.11.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:30:23 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
Date: Mon,  7 Dec 2026 16:30:10 -0300
Message-ID: <20261207193010.158276-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_113026_845799_2CEDF120 
X-CRM114-Status: UNSURE (   9.74  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 'gp-gpios' property is not document in ovti,ov5642.yaml.

Remove it to avoid the following dt-schema warning:

'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..a94428e3c25f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -366,7 +366,6 @@ ov5642: camera@42 {
 		reg = <0x42>;
 		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
 		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
-		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
 		status = "disabled";
 
 		port {
-- 
2.43.0


