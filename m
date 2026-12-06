Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2529D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P2Do/yh9;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dfbo7n4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VjeF4szM/Li9JmeKPubrepgLQQ1LzW+z0zcbJ1YhCzQ=; b=P2Do/yh9WDUDjD3lDIQ4ToxynN
	Xm2qXunJzgPA6BQMl9/hfMFkIhyDH6uWEMcjwh3VgDiSJJgD1DA5QCHwKfiWSHuQalEMSQ9Y7dYov
	jCFaC3/6UYzRK+gHFaxVUxZZlK9aUlejWNaay4k3LYtbUfdUspaAgPlKB/8UuUp8PkDT2KrO7NDRM
	Iu1yF60gezEyLlQUcx8QvfC2lWNCYTlETNfAfVSlMKZVd6oakgoVnrJgelzlahdnf3oh/pzDHWg5P
	Klyzs2hZyu8l3DCOmCWmy8NIzwPASH/kokA/xyZ5vNnSMNfvknwPa4+toLSS82PVeYNcNslAiNvi+
	X8RL1oWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaE1P-00000003hkZ-40eo;
	Sun, 06 Dec 2026 15:19:27 +0000
Received: from out-159.mta1.migadu.com ([2001:41d0:203:375::9f] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaE1M-00000003hkB-12OD
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 15:19:26 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=VjeF4szM/Li9JmeKPubrepgLQQ1LzW+z0zcbJ1YhCzQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796570360; v=1; x=1797175160;
 b=Dfbo7n4v3C38C7P9k6cNAYgPQs/+0Hwm4glFwvRDlEh4V32hkTt5ViRNHLBwaUylKSI5iXuU
 k15Oc0/CYBtB8atJHB9UEplTPXgttmRMhxe4y8FPhk0NfQgMRMqLwHg8UcnKBrJMOp7doYhXCrQ
 SU4PSFUguVhmrMTXGIKjWoTw=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4f7a3002acaacd9a;
	Sun, 06 Dec 2026 15:19:20 +0000
X-Mizu-Trace-ID: 4f7a3002acaacd9a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4893e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 07:19:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGAs32i0mNrvkjdppZakw56beqaXocpQo0anyk+7XQJpW8aAiES9jPoFAi3zu8DLyNkfkkjd2+yZAV23EqN2ytX@lists.infradead.org
X-Gm-Message-State: AB4q+uGNYkg6MQO9TJrl1XLWb1AGmfZ88mLfzJnf7mAHuxXYwnvMrh6G
	M15oUFmJkubAct1v0zPqeg4aOnf5XGmnVUsZXb10Q9McgVnG5oAmjMLe6KTlJuOIvRwgSb7RB8x
	MXbULU7yly2oDkgeiWeLe5vIflMx2co+nZB0ETtV/
X-Received: by 2002:ac2:51d0:0:b0:5c3:a01c:2da6 with SMTP id
 2adb3069b0e04-5c3a01c2f35mr56e87.22.1796570354739; Sun, 06 Dec 2026 07:19:14
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204091225.775137-1-sesame_h@qq.com> <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
In-Reply-To: <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Sun, 6 Dec 2026 15:18:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxr-8Pm=e5AC+kYWmbkNv==rFJMJJ6NhQeZ2FJQU9P+Xw@mail.gmail.com>
X-Gm-Features: Aa3M54qqyL5v2glmsUtrP512gOX88p7M2UK7dSrg1u9AeGQLHOH1EgGrpWoff9k
Message-ID: <CA+EHjTxr-8Pm=e5AC+kYWmbkNv==rFJMJJ6NhQeZ2FJQU9P+Xw@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: Only clamp MTE_frac when the VM has MTE
To: Minhang Zhang <sesame_h@qq.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Cornelia Huck <cohuck@redhat.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Dongjiu Geng <gengdongjiu@huawei.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_071924_943588_3C7CA2E2 
X-CRM114-Status: UNSURE (   8.72  )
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Minhang,

On Fri, 04 Dec 2026 09:12:25 +0000, Minhang Zhang <sesame_h@qq.com> wrote:
[...]
> Use the MTE field from KVM's sanitised ID register, which includes both
> the VM's MTE capability and the nested virtualisation restrictions.
> Only apply the compatibility rewrite when that field reports MTE2,
> leaving MTE_frac at zero for VMs where KVM hides MTE.
>
> Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
> Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
> Cc: stable@vger.kernel.org

As you note in the cover, this doesn't depend on 1/2, so it doesn't
need to wait for a respin of that patch.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

