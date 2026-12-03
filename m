Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DBA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yMMocQyv;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFnWG/3z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IQUp38thzI9skykLtOCYbitjyH/z5Zlq/HGD1/oDy9s=; b=yMMocQyvwMOus4Tg2D0Fq1eajd
	y9OkYs9DWti+k/7H3qeOygdrLuV493TuWG298m/I/ecPRSZ7FD3JPgEA4IBsZ8NllCMFv/r/6xLiC
	ee3FSzalFtGHIdARNQZIzQ42Jh6yYB4QlOIWIW2d6mnBlXKTASC/TunP31tYs2/oHc8POfs/9/ktE
	4TNa7yZHZQMCBd97peotHYEWH8hv7y6Q48z1mhOyODx97dEOhW8oNoKB74MnZkz5mHp6YgYIkQjfH
	ee3ts1yiSHLGYD0HTb4UbEldZBUIOb2yFSfz9m718NzPoFyvrLjS0fVPPFBChfj5DjGh5I2RmZbxw
	brq14lGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Ng-0000000ESiY-03kl;
	Thu, 03 Dec 2026 11:53:44 +0000
Received: from mail-wm1-x348.google.com ([2a00:1450:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N4-0000000ERvT-1EG4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:19 +0000
Received: by mail-wm1-x348.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso118747505e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298783; x=1796903583; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQUp38thzI9skykLtOCYbitjyH/z5Zlq/HGD1/oDy9s=;
        b=PFnWG/3zLPhDwkwx+Fe+g1k+vHNSO9i3QQUHWnw4hNtbjaRYpAs1kpSIrE7gnhdo/z
         aM0Mp0o0k2fLfH6jEZXf/66VikLcdzZkL5zWtUHRGHBs5MdTRCdEf+8sRZinIWXgVEMV
         NyG3XKaItLngSjhkLfRPn3hXf5n9yBlwp97sHZRRlDgIrr5Fm2NTuICwVXV8Y+ltAxDU
         VR3bgyJjcLp6WhZMY3scR0Y36Fqs5FEFVB3VxAIbeoy1RqM+KeopcMVX/TX0I0uW2nOP
         3WWfiAfg3SXEqzWuRlh8PlBYT8CFnWFnAa86PJQCnYNEzg8L0Cr99/xU8ff8DcPRqWvQ
         EvFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298783; x=1796903583;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQUp38thzI9skykLtOCYbitjyH/z5Zlq/HGD1/oDy9s=;
        b=ZNtA/w4sX0fv+ImHoyX6K0xyYlN588JkW/NzO0JEo9TOnWWYVQ07LrTzzHC1guzLEj
         O/d9XR1So4zxq+Jthg4+kOdD4TJnjjzAG1n48inMTWRCv9pPV1SwzTeS7noTsGetMgFy
         p/zYzZ2mQeSTRw0nuVxIsTh6Ys4qSwfHqdyz+NzkkY/N7a1Qj28Yeozq5aL2sDIsXX5C
         Pom/62XYHe5IrcPOV/3csCXrwPxECwyd9H8f/OkKHvG/F1IhvHQDf6lSdzziwiZJXPpF
         6qYp6BXXzP46kX9QXhz1To01m7EAHbyZYZUKeH8BQrme33l33X7Ja4bASuCROA5Pymqt
         SeOw==
X-Forwarded-Encrypted: i=1; AL+hErFfHgNGnGsxV7L3EVm5P3QNpayn9DVwp+yxAVVOeirbwNorUxVZHBc9/k9nw1SsWEEDKTqfGVmgbhBLVz9PCt2B@lists.infradead.org
X-Gm-Message-State: APuU4Z9o4ZfcMfHLJJ+1tgn1j2UxER+KcEuoMY7+LBMzJFAPUbmT/Rv/
	VpfCUHreb0jbhI0bFzZDLnldaKVN5nSsnNpkTy1kY4EwE2YVJFCCk4MS8pnAqa1nMbwNUnqsbi0
	GQFCkHTIMEvpoeBg01C2S0Q==
X-Received: from wmbgx14.prod.google.com ([2002:a05:600c:858e:b0:4bb:52ec:7054])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr983862845e9.31.1796298782524;
 Thu, 03 Dec 2026 03:53:02 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:04 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-20-vdonnefort@google.com>
Subject: [PATCH v6 19/24] KVM: arm64: Return VM handle from host_stage2_decode_gfn_meta()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035306_391289_651120DF 
X-CRM114-Status: GOOD (  11.90  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for allowing the split of annotated host stage-2 blocks,
move the VM handle lookup outside of host_stage2_decode_gfn_meta() and
instead, return the raw pkvm_handle_t.

No functional change intended.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index cc1579fac6b7..d94e1d94d995 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -678,10 +678,8 @@ static u64 host_stage2_encode_gfn_meta(struct pkvm_hyp_vm *vm, u64 gfn)
 	       FIELD_PREP(KVM_HOST_PTE_OWNER_GUEST_GFN_MASK, gfn);
 }
 
-static int host_stage2_decode_gfn_meta(kvm_pte_t pte, struct pkvm_hyp_vm **vm,
-				       u64 *gfn)
+static int host_stage2_decode_gfn_meta(kvm_pte_t pte, pkvm_handle_t *handle, u64 *gfn)
 {
-	pkvm_handle_t handle;
 	u64 meta;
 
 	if (WARN_ON(kvm_pte_valid(pte)))
@@ -696,13 +694,7 @@ static int host_stage2_decode_gfn_meta(kvm_pte_t pte, struct pkvm_hyp_vm **vm,
 		return -EPERM;
 
 	meta = FIELD_GET(KVM_HOST_DONATION_PTE_EXTRA_MASK, pte);
-	handle = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_HANDLE_MASK, meta);
-	*vm = get_vm_by_handle(handle);
-	if (!*vm) {
-		/* We probably raced with teardown; try again */
-		return -EAGAIN;
-	}
-
+	*handle = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_HANDLE_MASK, meta);
 	*gfn = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_GFN_MASK, meta);
 	return 0;
 }
@@ -1357,6 +1349,7 @@ static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_h
 				      u64 *gfn)
 {
 	enum pkvm_page_state state;
+	pkvm_handle_t handle;
 	kvm_pte_t pte;
 	s8 level;
 	int ret;
@@ -1385,10 +1378,16 @@ static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_h
 	if (level < KVM_PGTABLE_LAST_LEVEL - 1)
 		return -E2BIG;
 
-	ret = host_stage2_decode_gfn_meta(pte, vm, gfn);
+	ret = host_stage2_decode_gfn_meta(pte, &handle, gfn);
 	if (ret)
 		return ret;
 
+	*vm = get_vm_by_handle(handle);
+	if (!*vm) {
+		/* We probably raced with teardown; try again */
+		return -EAGAIN;
+	}
+
 	*size = kvm_granule_size(level);
 
 	return 0;
-- 
2.56.1.911.g883d8bcb20-goog


