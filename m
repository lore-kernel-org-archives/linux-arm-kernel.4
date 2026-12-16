Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466BC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wF1EoV3S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbhEbF8t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rWK4SJMxqJMPdLJ6lN5VNTjyJTuTTDFKWGQOZuQxh74=; b=wF1EoV3SO5eQLHwqJF++w7zLFj
	caIYZH6LuvwQ6fnYHwWWiokJUfsyoCEZxDmWk2crTRV45iJIqNMgK9fkWTDyCoSd5uqJ/OF7CHH6b
	/+BcVU3gMKbkIa1GDjBDy3O6/zDYCeLhTFFOr0NpCR8lggEepn2CfQfQGHaYcGkk1jJahfZfEV0bk
	E2Jf1e6gLriGyTmE1Posda3guuWkiq5IcMjWamB3Qf4XmLvnlEqZH+0+fgrklnc5+pe2Q53oq266H
	AcYo7D56aYeP6d+Ypgfp+JMOQi78VdfLCqUH+Irk5aU4toTjRWk+y51yZ+oeo1kKUxAjlMDer/WRG
	qzsFqlNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdng4-0000000Dco5-3PFq;
	Wed, 16 Dec 2026 12:00:14 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdng0-0000000Dcmr-2jUq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:00:11 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1332571b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 04:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422407; x=1798027207; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWK4SJMxqJMPdLJ6lN5VNTjyJTuTTDFKWGQOZuQxh74=;
        b=QbhEbF8t64LYzFDocSI3E7/VMYgc390fWMHfuOwE49nDbsCi4jfUcxWkK8wuEd/hZo
         b88P/7MuqcGWcslLP3HUe742PAk0mw5/+5BDkj//u7mhi6J19hM12sLSIbnAymvxSEYZ
         EXxKrH52c4RA/haYyDW8I8GPOpKU8VOcTctZFmobOBTzuyEdiec7JbP1fwZ3+Cnvwwds
         VqJ/as8mj1CUrKqDcc2rGIskU2FfDv2GrcKWQSnc+2V+QXKWPeqY49RCCCIvZ+riHcku
         r0TYpb0YSTqCsrWMhdE+ejXlaVECexPr/jETOkoUcckaAHpPIwKN3RvL8/Nyh1gfg1Wt
         pCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422407; x=1798027207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWK4SJMxqJMPdLJ6lN5VNTjyJTuTTDFKWGQOZuQxh74=;
        b=1/rGb0zKOZn8e9V39H7JeMALhgAniyp4/x1d+u/RZxIq/eQONubNPbFbI1xWVpEu3g
         uFYKDl26bsYWOtZ1ieaIXNOTUG+6MBHRkIRVL6fgO6UyueK8/ZEOqaSKszd2MOtyz2r0
         9zm4RSwSxTlwQMhfsaNCKDvHeIb02GNaYRtaKijzSsKHGehknJfVusA+SW4h2NHQ8lz/
         UcrkigXt4l7VmBXOMs2iy/cfQk1lsFqljsxXlb5YEHzItyj5ALAa+fwAv8oIKi3z7eAa
         HR1o6UfcLfgzWXk+HIyqR5U+E45pxa2Fqtfl+jMa9J6ZFFxFcEAAKK5rhTyRCVfDnqla
         nYHw==
X-Forwarded-Encrypted: i=1; AL+hErE/ucyZs1+Otl4GqvzqILN5QVBOZy3ZBIIAIoc+7RMHvYd9UlL+ztvtS4mB+hAKXA+CnlDhAdczOz+U3BvBTC2Z@lists.infradead.org
X-Gm-Message-State: AB4q+uFbYIJJS9vAPkR0PVoWRZ7hv62Qo9nrpCnxlNu5nSv8YnrUx1cb
	oKxATnU29vfCL/r+7+f79HNn8GH/iER3L7yLuP6NTud+cvzJ5RX1jqaZ
X-Gm-Gg: AZFdTZdvNGGU2mOpaTd+Ri5zQOUWX1NbPPvXorMzDXlSSFyyPklM1C2xpesRar3pag7
	yrioHZSFOlYLs7oppgDC2140chj7smmHQg2JLj42UGKRcOvC3wK8+kkrGhXZ/AUsZlUICbwxBPD
	0Sb131b8iaCOrNepwASrl+JJWaUo/HnEBx/+Izb9i2+5bO4b4uasmxJ6YMr2wl/G/BnhZwxm4B6
	X61jddM0oif1vmbbzIWtB5CGqJnRhDBxpwWB7tUukmfYb+i7eONsepxoojm0mJTYbdJW+8YWUh8
	PtxAy1P6UOOh/pf/Gbk0ABQlsPenQjPu1QbjW9rRi8PPKUMryNKHYqkGQ2NPEh5YkhfZ2Ewp7uA
	GJM1TLspzJh/HrNI03HFfk4O76l9UG3NMBLxLb/wOxjc8N3OylKPDYXqpJ4Iev5M1TlFExgqUOa
	Om5U7DaKC2UqAXt7HKpH6TZK129u3GcYsoM/mpXJjoaJYdvuSnjl8iaw7fg8wQV03LjG8UxR9mM
	By/9WSXmMtDB7TgUFOpWsjyWgdz50oFwV+LZRBvrEY3Zk2DZwIsF0jZ7hCle3oKIT8qO39IzNMI
	0FUQU5qdaJdpM8OP3QiHBloQ0TlQ9rKlYv3GA1sn6Vz7OHNXdN9LuiyZjbEeb+bfVLSFbU7QCle
	6hlAU4UZ+vFhsE2wleITdyNJAXbEB8LJo/PjIpYSmymZF11LzRB6LYN49YLmIEbrMkRFMlKA00c
	TYCubwOOaUE0K1ZIIFya29dh/VsVg=
X-Received: by 2002:a17:90a:e7c1:b0:3b4:fcba:8c50 with SMTP id 98e67ed59e1d1-3b94d10b250mr1063749a91.23.1797422407536;
        Wed, 16 Dec 2026 04:00:07 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:07 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 0/2] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Wed, 16 Dec 2026 18:59:48 +0700
Message-Id: <20261216115950.999-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040008_707936_F107A489 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Link v2: 
https://lore.kernel.org/all/20261215115945.207942-1-phucduc.bui@gmail.com/

Changes since v2:
 - Drop "Hold a runtime PM reference in IRQ handlers": the SAI IRQs are
   not shared on RK3576, the only SoC supported upstream,and the fsync 
   detection issues only affect SAI >=2311.  

Link v1: 
https://lore.kernel.org/all/20261214112640.532744-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Restore the pm_runtime_use_autosuspend() call.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

Best regards, 
Phuc

bui duc phuc (2):
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 111 +++++++++++++-----------------
 1 file changed, 48 insertions(+), 63 deletions(-)

-- 
2.43.0


