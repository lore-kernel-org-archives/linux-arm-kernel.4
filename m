Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3E0606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RKI8UjQt;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=krI9HpGl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QZjSJ+966dupVIO1+E4wYoVYbioLoyuEIskJORyy7Ho=; b=RKI8UjQtZp8s6g
	JBIsoU5cYNVQrdqfPPUtatohpH3vMcNyWDUZT06XCyKfMhLzCzmTcPhFoyj4QpwbDZiqW4939ngBH
	hyiQ8QpXipYOG5M9zNGuvIfP8quTW55h5Ydf060RuKABM1zglKdu7iZUFxq70gatEC4gTHjDtNUQy
	WLU+3b/pRrC57J2Jmq9gNorX0VyPHcfB+sLNNMViqQPep8fm+2MaXy0nrAaqkrvqHPHR7NyxIBYWk
	e77V+EPoLKpy8PKTkoZsshiVnz0QSPu4Xm3ajiKFf/cHLx7DQpbVJTVSLzCTh6exDxb49FZSITJEy
	Dk+fHows2PL0WWEfhcyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2U7-00000006wTx-1pCf;
	Mon, 14 Dec 2026 09:36:43 +0000
Received: from out-172.mta0.migadu.com ([2001:41d0:1004:224b::ac] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Tx-00000006wOZ-01ib
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:36:34 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vnmO/jHt0nt8wDY5IwVRh66g+49PozLYNsAaZpgMYns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240990; v=1; x=1797845790;
 b=krI9HpGlkwZje5wjZu2gpj1mcbWeYMDKBs8tDH1Cf3+4/ma6KacInjceiBNX0i5LawLhw6WW
 xBFA4rXqDFH5757ycm6+VAL6Cy3e2+/btw+tVHk3lraYn0pda+tAtfjLm9w4h9J01XgHRo4hBxd
 bst3Pjr7QYZmzmjfeZx+kWwA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b467f155917cab3d;
	Mon, 14 Dec 2026 09:36:29 +0000
X-Mizu-Trace-ID: b467f155917cab3d
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 04/18] KVM: selftests: Record the ucall pool's guest physical address
Date: Mon, 14 Dec 2026 09:36:10 +0000
Message-ID: <20261214093625.3652669-5-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093625.3652669-1-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_013633_252322_B0076F58 
X-CRM114-Status: UNSURE (   8.50  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A protected guest has to share the ucall pool with the host before its
first ucall, and only the guest's copy of ucall_pool holds the pool's
address.

Record the pool's guest physical address in struct kvm_vm, so that the
host can pass it to the guest.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/include/kvm_util.h | 1 +
 tools/testing/selftests/kvm/lib/ucall_common.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/kvm_util.h b/tools/testing/selftests/kvm/include/kvm_util.h
index e2618877619e1..adeae7aebe48f 100644
--- a/tools/testing/selftests/kvm/include/kvm_util.h
+++ b/tools/testing/selftests/kvm/include/kvm_util.h
@@ -149,6 +149,7 @@ struct kvm_vm {
 	struct sparsebit *vpages_mapped;
 	bool has_irqchip;
 	gpa_t ucall_mmio_addr;
+	gpa_t ucall_pool_gpa;
 	gva_t handlers;
 	u32 dirty_ring_size;
 	gpa_t gpa_tag_mask;
diff --git a/tools/testing/selftests/kvm/lib/ucall_common.c b/tools/testing/selftests/kvm/lib/ucall_common.c
index 029ce21f9f2fa..3b9df5735e087 100644
--- a/tools/testing/selftests/kvm/lib/ucall_common.c
+++ b/tools/testing/selftests/kvm/lib/ucall_common.c
@@ -43,6 +43,7 @@ void ucall_init(struct kvm_vm *vm, gpa_t mmio_gpa)
 	}
 
 	write_guest_global(vm, ucall_pool, (struct ucall_header *)gva);
+	vm->ucall_pool_gpa = addr_gva2gpa(vm, gva);
 
 	ucall_arch_init(vm, mmio_gpa);
 }
-- 
2.47.3


