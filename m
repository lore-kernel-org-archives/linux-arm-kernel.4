Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA71606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oLZ2w98n;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=VcMc38jc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RaDo6bs41N3isUBJsgv3JOvVAfqmdvx13bu73dWlh5Q=; b=oLZ2w98nH07xQhhouXOgeNOC6b
	kZEPS6adtHiRDc+I5ia9JCS5xyayaak5Pk3Q66P+pvk//vFgIMGO21ZPUXoCLdnvOznu5bVnhLUQ4
	/E06DlTh17XRziPNVRBhofe7vW+xckD5fdJP6EAH4way4UjO7Jw9PzNrblOF+vV3xds3bPmvKKIWQ
	/dvhxKpZ2Ke8LhZ0PPsL3HRz9x6d84dxXaQF7ZlqW23UKN7JR/yXlsRjV6ZsQNpaaumN7pMYtLYg/
	7URIXiPI8m2Zs367Bu1BCteoMluSn8HAFz+tZ8mINMlXmduHPmOZk2lkiYqug0J1jVMpn+L/6U5EI
	MfzkGo5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3hA-00000007BpC-2RW6;
	Mon, 14 Dec 2026 10:54:16 +0000
Received: from smtpbgau1.qq.com ([54.206.16.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3h8-00000007BjQ-1C3c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:54:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245625;
	bh=RaDo6bs41N3isUBJsgv3JOvVAfqmdvx13bu73dWlh5Q=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=VcMc38jcDmV2xCeWx6rSvFy5F7p7TD5N/tmmkZXzLKnDVyz+WKt3aTIWVRhyFH4bM
	 f0qPXe7a9NW4LGkUU+8g1He9LvoJtuxKqbbdhhit8CDi6A8dCh3MhYYlIR6vA4hIbE
	 fEGoucQ5aDzb9QDx8Ca7rP42F8Jtuj9Uhq8I/VUE=
X-QQ-mid: zesmtpsz1t1797245613t883e2e94
X-QQ-Originating-IP: +LaNurilP6AX8RQjDFoJMVlD2Jl3Cwt/FoiF173E45M=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:24 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4006696859840308834
EX-QQ-RecipientCnt: 10
From: Jiangtao Liu <liujiangtao@uniontech.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@uniontech.com
Subject: [RFC PATCH v1 0/4] irqchip/gic-v3-its: Restore LPI tables after hibernation
Date: Mon, 14 Dec 2026 18:52:06 +0800
Message-Id: <20261214105210.669966-1-liujiangtao@uniontech.com>
X-Mailer: git-send-email 2.20.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: M9AquE43KVihLHwCfPzfXL997DvmsyBXUMiXaDwk7jfQ5vfUDXSlW3Zr
	2RjSJZ3VDQrai7QuefFY1dyJYlEh6QpfKRzotDxCjN0tsZweiW1GoCfK0amE2L1QaJjArUh
	eo6DeTl5DhNA+VbIPi8LDLIV4XaTRHTHz0zOjz+H24cjYqQIpyvNIuBL9cdWgjzovEBY4AY
	U3zt4csG+QNjeMBwxsZ2M5BPKrfBqgkYOxHFwdFPnoyvrcu8XEXXY9iXNR7URuQUpq4vi8G
	vcxqE82UIaZry00YqQr1EE8OsJLt+ZJus6keTE+uOY0q80kDm3t7KAXZTw6pfADqaQuZjx+
	S09EeH0X3/4ZfZD3y8HlWNisLAN3uEfhODP/4PA/VvjpzTXbcOm+/0BTnWF1p/mR32c/kRW
	CRpn+mlcbgtC920nXw11rBuDx41d84CGIQv2dJACuhoQLzee6a5iHOWJ4/OLq3paR6rJ9Le
	DIgDaPEg+NIlumZgcqfRaH9LiBpv75PQS+m8Z2MlUTRDA4x/OeZvd7gVcmZAZz+kay0ZGhX
	TL+WlXB2al7twt7xUcqa6JTxPXuaQ+S+vHeFDCJOVaq7j4Z4Weu+y1NIGQmpMW/0jSW1ApH
	VFPh93CJD8RoO7qORW39WICSc61Fzk7/aebL92y6t6ImZMW3wKjbzLd22zwLfZFVIGQgjVJ
	AHXEOWrFayKflNna694nfkOC/GOPqVgBC7wncIBiDtWCwPtQZU1EbBxe2JPCUML9VqIxo3l
	QgQVKIlqBFRwGKC2JjO00GHwLFxO+lasvENdYpo0znMzoc+bjsTb8DoVRDAzKlEPr9rNQkY
	7sOa6BqOVE6DGecEQI1R7ZhmJsjBZl9RLoRL0doRDA50ZRZbApOxFYyZth9ypL7uAd77W59
	3AY5Acuz5G33bdb0V6W3xLVCylrQfX/TRaUvTqGvR2R7uE6dUM0qFoZF6/zxue6TpbN8Fb4
	5K4nrTCIafDfGyM5rDLHRcqVneDLiPbgDclqtlJfLs8zVuM3ifPVAbY9slXNrenIkbH6su0
	uRmYKaNnBMLTaKoQlEOz5UoExz5Qo9BdxGxZw0XkhTYhrecRCffkogaJ5HmGzZb3MrjGLX3
	pFHa+ObMxLxxCmhPjh1IPlRoON2dR6ZjYzNGzzKyseCKgZoJnJnDPASa+59kD3dUw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025414_711372_3AED3FC5 
X-CRM114-Status: GOOD (  13.18  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Intermittent NVMe I/O timeouts after hibernation were observed on an
arm64 M90F (Phytium D3000) running Linux 6.6, without forcing kernel
placement. In a failing run, the restored kernel updated the LPI
property table at 0x2000270000, but GICR_PROPBASER still pointed at
the resume kernel's table at 0x2004a70000.

This mismatch can occur even if firmware initializes the GIC correctly.
Before reading the hibernation image, the resume kernel programs the
redistributors with its own LPI tables, which may be at different
physical addresses. Restoring the image brings back the original
kernel's table pointers and per-CPU LPI initialization flags, but the
ITS resume path does not restore GICR_PROPBASER or GICR_PENDBASER.

This RFC addresses mismatches on redistributors where software can
clear GICR_CTLR.EnableLPIs. On the M90F, the bit remained set after
an attempted clear. This series would panic on that mismatch rather
than resume with the wrong tables. It is not a fix for the M90F.

The first two patches factor out the RWP wait and table programming
helpers. Patch 3 identifies syscore resume in a restored image. Patch 4
quiesces all ITS instances before restoring initialized redistributors
and re-enabling the ITS. On the resume CPU, it remaps internal
collections and issues INVALL for valid external collections without
another MAPC. Secondary CPUs follow the existing startup sequence.

This covers dynamically allocated tables only. It assumes initialized
redistributors remain accessible while secondary CPUs are offline.
Matching live pending tables are left untouched; cached pending bits
and non-coherent systems need further analysis. Is GICR_INVALLR also
needed on DirectLPI systems? Feedback on the PM predicate and stopping
resume when the tables cannot be restored safely is welcome.

I tested on arm64 QEMU 8.2.0 virt (TCG, GICv3 ITS, four Cortex-A72
CPUs, 6 GiB RAM) with swap on NVMe. Both kernels used the same base,
configuration and test-only EFI stub change to control resume kernel
placement. That change is not part of this series.

Each kernel wrote its own hibernation image. I resumed one copy with
normal placement and another with zboot_image_base=0x100000000.
Each result below is from one run. A pass required a matching SHA256
checksum for the data disk after resume and a normal guest shutdown.

                         Normal placement    Forced placement
  Without this series          PASS                FAIL
  With this series             PASS                PASS

For both kernels, normal placement kept the LPI property table at
0x1000a0000. Forced placement moved it to 0x1034a0000 and changed all
four pending table addresses.

Without this series, the forced run reached hibernation exit but
stalled while reading the data disk. The guest reported:

  nvme nvme0: I/O tag 24 (9018) QID 0 timeout, completion polled
  nvme nvme0: I/O tag 0 (1000) QID 0 timeout, completion polled

The host stopped the guest after 155 seconds. With this series, both
runs completed with matching checksums and no NVMe timeouts.

The original diagnosis came from the M90F investigation. I used the
OpenCode AI assistant to review the series, draft the PM and ITS
changes in patches 3 and 4, automate the QEMU comparisons and help
write the cover letter and patch descriptions.

Jiangtao Liu (4):
  irqchip/gic-v3-its: factor out RWP wait helper
  irqchip/gic-v3-its: factor out per-RD LPI table programming
  PM: hibernate: Identify syscore resume in the restored image
  irqchip/gic-v3-its: Restore LPI tables after hibernation

 drivers/irqchip/irq-gic-v3-its.c | 215 +++++++++++++++++++++++--------
 include/linux/suspend.h          |   2 +
 kernel/power/hibernate.c         |  10 ++
 3 files changed, 175 insertions(+), 52 deletions(-)

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808

