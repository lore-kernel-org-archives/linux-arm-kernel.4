Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E238B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZyuW/1F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLOqgP8I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zJqOaaKbzJ36tgo7bXApWTOu4MFK/dN4umE17yZgREU=; b=LZyuW/1FpS4IBodM+cqsPnvzoQ
	bqDxl570mErBZLMhzXG+DdL3Jn4SuCo1D7KXMhzoII19uTOjm7JxQ9ukbDDP9Fa41fsEi+qJuHrmL
	jP+JGk78Oo2YDZaM3Sz+GYPDjbetrCVwFzMW17yy4E6RNw8S49JDO3TnRXpE1kpKUTbq9vWZTpqgi
	HSANzsEReXFFbaXN8RPA0Ka8hiyR9p58XZfdnfQrI0/et3/Solsq1k8DD9BascIwJMBkTNQCDA/Rg
	eQfTMBVmtE53ahByRuwd/Dzp3FowdDSzc9PucpBljBm89FqGiaO4JGXcywJR5wAGOatF3ps8Is9Ys
	13H+95gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhHF-0000000B3RZ-0zdf;
	Wed, 02 Dec 2026 10:09:29 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH9-0000000B3J2-1kgd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:27 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386c336eab8so10428173eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206162; x=1796810962; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJqOaaKbzJ36tgo7bXApWTOu4MFK/dN4umE17yZgREU=;
        b=bLOqgP8IPEjnvtYHo5HIFJTcLWXrLF6jq7hb/Oae1mAS4LKtQELTYV650cE0O7uHtK
         ns7L9LmQWU45quumNU4n0FaD4dqczJHFzcXBTUAY009Wcu33uvaoU6/DxfCQKiWUtt7K
         Y3uYw78jBUSt8sCBkgHR52W/MY/WDeulHKpWd6/yxfM7Y8phNjTUATM1ZSg7P38omiA5
         5xnc3/IzQFyqDYpo14Z0KFpvWFBXJmo26ZuLIF61mhi2JhZLBRJSTMUcO7WF9Yx3AKrL
         EpZbhKSdnNO0RuIB/JlTq8uQR1wi988s3TYEpJoQ6q90YaLof6KLshA5pexsX2dTqsy8
         Gdeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206162; x=1796810962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJqOaaKbzJ36tgo7bXApWTOu4MFK/dN4umE17yZgREU=;
        b=VLmwA94AVr6TDZCa/SXLCkEn7LAImfqbgg/AUceScARD1nKawH91QQ34pNbSlR86CN
         bcJRsh6hfkQYIjwZh5+MDfCzbrKl0bpEYYOZ/UTxwB4TVwkOK24OAtP/X+wmXDj1Zwqz
         LU3aZMHvRbeGkvI1moUuxZ3/GwNEP0LvHyoAt32t5vwl5yd8EJ7gX4JMIBpm1jaJe+BZ
         5ZCN3ZTXEkFiGyRVOen1pHahXrKnw0PEn4Wdh4eP5tZ+04/GFSwjGdIFiIVvLzPHkSwu
         hvEWg75+1oFx5gF66oQvCYEtMvE/MxwWJLxAew3qXNF0F+mE7PVh58PZONBSj6EQ0VkQ
         u2Sg==
X-Forwarded-Encrypted: i=1; AL+hErFr+6vILIlCPKv1jL8YJfdGW5ytpsTB/ccwNtywH4mjWyIDB7aOX1O223WFAVPi894iLmJNvtxSd0RvLwcMQbOX@lists.infradead.org
X-Gm-Message-State: APuU4Z+WBx/NwV0kvH72HsSRFE49CYTcnLSuQ+PXiP/RKGkRDOTslHlX
	DFKGwN+78OF+CH0dtwZ6EaYuMDgkWATmB7cTH7IE2VjeAnooaY6oGWQK+NZ5
X-Gm-Gg: AZFdTZfk6clAC8sXZef9nlwUV2Fk50Ova+2nyT8mCPQN5XtAVmN1mMn4ULbQ/lmycDg
	3/uZWw+jrSZMFeLxbEoL+5Ba53icMDX0llo2AkNfvTsd5ggQMwmcK7qJRW6HvyxfKViVsn9qxzP
	vTeB4sMS/O9liOsP2HXvIB+utgecHUtB8y+QzAgMB5XB0Tf3LV/cUXVzh9zSUijUcwwlGIS0z+Z
	uG1ykQf3cVH73vo1KKCU2vRZVUNhI5YN/6vtR6HxnAS0oz/Wse+ZjS6Ol2/6M0dtX+0rHK+QpRN
	pqgZtrEkxdbGwO4PEyxx8gz8GHr9k16Ocvlpd9FWlhRVGaol7Jo+K9yROhEsjQW52EebOyGnRJh
	3KCm2Y8cpQNc3BuFEvBl2MtoFShzgQoOHhuaYTGLEZ+4hj8TfFDhrnx8C5uZzc6soceKn2ImvOE
	aGOKKyjDrUc4dI9DDpdBluwNsR4xZyk65Dx1ya2RYq02OmY6DXCby1rqVMDs09V+6sj9Mw7QfV/
	MVN88TP1KHAaRX0jp5Pw8rD4nDU03maXRFCBE2KQkvNEx5AWh53RdE1amoYWpp3p4LnBTqRAOZq
	iUTEB4wblT8YbE988b85o96WdtSNYYTpw7D45q++9/9sIuEa74OrWbkWs235l7hydR9pWWvLMGf
	F/ZStfG+i/7XRrQ==
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-3856c6b010amr39485767eec.1.1796206162416;
        Wed, 02 Dec 2026 02:09:22 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:21 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] coresight: Fix fwnode reference leaks on probe failure
Date: Wed,  2 Dec 2026 18:09:17 +0800
Message-ID: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020923_490907_C58719C3 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CoreSight core releases the destination fwnode references acquired
during platform data lookup when registration fails or the device is
unregistered. Move the lookups in TPDM, TNOC and TPDA after the other
probe steps that can fail. TNOC and TPDA also return the trace IDs they
allocated if lookup or registration fails.

Changes in v3:
- Group the three patches in one thread following James Clark's feedback.
  No code changes from v2.
- Review: https://lore.kernel.org/r/b83bfb3d-d654-4b99-8ed5-ddbbf90fa6e1@linaro.org
- v2 was posted as three separate threads:
  https://lore.kernel.org/r/20261126-coresight-v2-58e559131f2f@gmail.com
  https://lore.kernel.org/r/20261126-coresight-v2-9e483a5f35a7@gmail.com
  https://lore.kernel.org/r/20261126-coresight-v2-e1077abdea61@gmail.com

Changes in v2:
- Rebase the TPDM fix on the CoreSight next tree.
- Add separate TNOC and TPDA fixes following the review of v1.
- v1: https://lore.kernel.org/all/rc-b1-20261110-vc-178-2d9055f946c8@gmail.com/

Testing on the v2 code: the baseline and patched TPDM, TNOC and TPDA
objects built on arm64 with GCC 14.2.0 and W=1, without warnings.
No hardware or runtime tests were performed.

Yige Jiang (3):
  coresight: tpdm: Fix fwnode reference leak on probe failure
  coresight: tnoc: Fix fwnode reference leak on probe failure
  coresight: tpda: Fix fwnode reference leak on probe failure

 drivers/hwtracing/coresight/coresight-tnoc.c | 22 +++++++++++++--------
 drivers/hwtracing/coresight/coresight-tpda.c | 29 ++++++++++++++++++----------
 drivers/hwtracing/coresight/coresight-tpdm.c | 11 ++++++-----
 3 files changed, 39 insertions(+), 23 deletions(-)

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8

