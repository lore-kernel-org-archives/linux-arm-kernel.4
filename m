Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A65606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p5ZuHU6R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uquwt1/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=; b=p5ZuHU6RMZAaiD
	jxtU5znTVTV3iHhjVvjP2PiJYMJdLYjDJR4pkFSbgMa8NJsYDmuuEqxXH5dG76d5ICHidfz0AbTpz
	THtbviZ0OmC8/datJdlGO13lMwWG8u+HiVt/ryeMSvGK8Zzhqw1eSHQsJb4p2osD8TCPNrXBu8gmZ
	f+W8wr5ZAvaeJi5UDAhbEO/krfJaSdbnH2fytlvu7/3ZfppxSAmajedp+eqCR4l9loXUHoaDRd0Za
	5xcNEBImYolU13QPLftAOVC1l98ynhtc+zz80pLdL35uuAgqu3ZzLWw6rU7rCyO+SLF6m39WUUKqW
	TXQA7Gzn0CMzBZDoFzSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr2-00000004jOv-1DOi;
	Sun, 13 Dec 2026 11:35:00 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqc-00000004j1J-2E3b
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:36 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5336a723adso299798066b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=Uquwt1/co2eTvpwCfMN93rgWy+xS87hc7C5NS37YJQYWoGjoIu3ck4xd+hYiCgbxts
         P2eW56vM/s7gDtHDNUZi3CbDTsjJJQfotzQ0j0SKW1wbr6Dhe9Y/UXOp7yaEX0rYQNB6
         48dSA34edmUor0USIAa401mAS99KyxPxgyLy7lBgFCD18Ewxd2zXIWUOof5GRXXp4hn6
         jYB3thaIpq0vqnsoZWCA266ZJb+VCyZt7KxY1cLexKV8rXKpcSQkJoef4vQV2w2dqrs+
         dKuWAunVNOCHP9E25FgoMLeJCdORi7dZg+MonmtnKwH+sn9GYgYqHArrtBVsR57kMLcg
         T0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=QMg5QDaUxV0FOqzbim5t/UjGduvN5kxXTtbvcozEyMX5bF3/5DNafy5HLxZznqxZ6U
         Id/Fl0wnZ7ihxuB8n1Vm1maZzORM43HhYPES9wxQ63ZOB2Hlz1FEm+jYltK27CvsAW4t
         kbQxrcHa4SfHqLhw7X1MQKF6IlFWJnHD9kd70rI55WnWfEKFO7Vp625v78z/AR3ry9gX
         jkiUyQUdzLmPklIZgCerFL1lF4ItXvnDo5yVdx4WFtUM1poL9CiwGbNqOfZhDDc/e9mK
         WVA7dLLRzWvkRH6/wBkPGLgUlWUNz/MWTJ+Lmi8z5JFarNLL3uwC03O+J3pyRp0DgiOF
         fXIg==
X-Forwarded-Encrypted: i=1; AL+hErG3koWR94Ch0WSwFfJvogX3uMOngb7MfEWHXHrgSaEoRh3X/dASj9VfNCoY0n+yjJAqvv3NyUZ5tD6tjq2xmgjp@lists.infradead.org
X-Gm-Message-State: AB4q+uFpwNiasqYNtBamcMIR9ybYV8lZpM1zCYckzPjkH68/jgAOQM32
	ffleRtRVf/ww0Xn8/SK6uIoEdlKMC23+yGDteJZA0EHvzQG7HVrmzfY4
X-Gm-Gg: AZFdTZcg4F72sU0P9Jv0mINP/iicAJGylujYpsQNpgPZTfUWkwsNl0/NEpAAG1VjNVZ
	p6RaaNs7yozfuiR/us+6GT016p3Pe2pvfRy4ZcyTnm0nWIDSQVdwklrzAepr77HcXgD28ttnxfU
	iCQ12hOaiDWyb4P2exFKEjHCby6vXKoW84R+nF9Rv4+4mpa03jNuShYasjvtmsmZtxItMqV8OfC
	VvJtkMmKotcFLndt7/P6CdY3OODbmvMiCfhWWB79CpM8e+2oifbu1fRIBrMfajhN7HCYo+DSEIU
	UACl0ARo22K3FKJAL1f+cFo5Zt21EhUTLuXi+t5p4nGHPcsx9adSUir29zd07zWLh+npLUroPJL
	wkSykbV9nq4bpfzBCyvEg7lTy7MOczxBxEcpAj+KeKG6BevC4TIg4bLAZVfj/bWMpT09JI4OcA7
	rgJ1loicht1q8ND8VVdYk1mQ8X6Q4EhmbtrGjkMLCC+HzzC539BuJThlwEE9dbCOFVuF0lXco/c
	8h2qNAgGaVgGpT2rUP+ht7eOTb7eRwUrTIXz4son0Wf6Uy4aFhOFdmjPe6sf5kR6xD2nmE8IDNf
	EINqpt4ktaO2LVyXKkCGIGGVcw==
X-Received: by 2002:a17:907:944c:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c55ed956a3amr211557766b.2.1797161672482;
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm57297766b.47.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Sun, 13 Dec 2026 12:33:44 +0100
Message-ID: <20261213113411.2139181-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033434_590742_2E6FB2FB 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index f764e7d1c573..7c4dbac4206d 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
 	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+		bool zero = tmp == 0;
+
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
 		if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+			/*
+			 * A slave port at address 0 is not a register
+			 * block (e.g. the BCM47622 UBUS bridge), skip it.
+			 */
+			if (zero) {
+				bcma_erom_skip_component(bus, eromptr);
+				return -ENXIO;
+			}
 			return -EILSEQ;
 		} else {
 			bcma_info(bus, "Bridge found\n");
-- 
2.56.1


