Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1ED606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLfHZTL1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RKnaQO4G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=; b=CLfHZTL1JjmaUDUT7C1d6AxLIX
	s3mK6bUYtPnvQu1LdgX7cbfF6VvOfnLmkCewWBnkx4uOmnwgoy3ETdncV5LTU552dm89qqfMhPYlt
	YJKJ0kIhFeRXd6I9h+PfRQUyA1wC+deRHJVZ2q0yDqdxdN/8EWINEGf6aJklxf9xdZrGwgcTGtRvu
	HSo9zxeixPcTqjDUme/0fmEb+s2RhwjFJlAutx8VschHYfE3quaPJg+4dMtSmlFQ0xZXX2tWH7AgX
	pf216b0/vSYyavJORlzJECUIKXYdZoxA4hplE2QzZQ3KWW1ye3cMplK6WYKrXH0I77Q+2IpP7tfdh
	hO+Q/yMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxKt-00000003tUM-001m;
	Mon, 30 Nov 2026 09:06:11 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxKp-00000003tTw-1oaf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:06:09 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso8167e87.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029565; cv=none;
        d=google.com; s=arc-20260327;
        b=TtHUZU+ZcRzaJwMMGfOcqsCDCgwlbyQ4U7z5Lr/LI0S4pxG6JCouw41dM8rDu6jmsN
         tRO61cdHHsBceRRvGFy2d+l6yIaG8lmAUdsGPmMe5ak+NPDuEkRLAl0KI0xM3Qhshpx1
         r3MdNLqH2TRMly7fidTPn/TS7PFcE3vu9XGX5wCrChQ9AuRBbqE5b4rBtnP/7T9LBZnp
         pH325zW8Rz7f6L1YalbfUSW5MJdS44MSJ62YRzVL/mETbBy1Ww0c5qHp1CkBdB6WAsC7
         6N5MBFvIlJmz4TrZjKgEubwrlqTaWeAgy2651ZqYOCz64+ZfGVspKX5RfssShlQPwLd8
         qfgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        fh=NE9Auxmqy4/AUN0ZGJpIfODE1k8GV13CI4GeYoxlUBM=;
        b=rc/xC6DKAFo/nikDtmZk+1D8IC+xv7f/+K9HOw88aYMT2Wi4Ubx8Dgidc0fSI2N/4b
         lViUWy8wJ89NRLC22qC6qWkUvvB+5cS5RCM+IzdLK7mNNbQDCAcQkIZsjNLUET6ak7tG
         EelEt+fq9zLjA74OKG5Envwss7IuZt7JkAvecvebZ07bAc3ODwwvxexxtdGfyNazEY0A
         eu7siCndTsfgnI2upfar+GtHGB7w/L4QtcyaTX2s5WmBIn8MGtfiX+OYwfZSF/f/G6Ip
         +3bHubFgLuvDybXHHX1T9zliBLuducbiJOQyP+/XO7pK0lBFBI6fZkzITzW/WDpAoNVF
         nYdQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029565; x=1796634365; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=RKnaQO4GCwm9nD4Ui8tOb2IeIP3DiI9PwWe15agEYk7VbkOr7wErPFBZSAtnKs6GGl
         2xuZqmpO2Y3TVE1u+uveY0XoauylIIh5yUBCwB+ViZin1fNafzUrru65gsWU5Bz8IkYm
         yCBr+VFGL8p6UjfbpnqW69O9fGFX0dtitmEb2pf9/788Bvk48UvOdWQAMetPLE3SHr/9
         1XqYP2ouGRaO+h+3Sc67B4GgSbsAH5GF/nhIVeN/FlIzM9f/V+jEA1pIDJO6PNc9DJ0C
         m/uGxx0bMbMsz+0sCJdD9miaPcaNC0hrE3MuhtZFvKz8/UfBxGxDCLLV+xR2/RLTsqK3
         NRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029565; x=1796634365;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=cfGibTex3h+zF5fPXwfTwc1gaOwyOILliYOYqNXE7q8e2sIg8bx0Q+6Huyy6XdS26N
         zFUyOjAB4OKWW/sOLKq6Zotc27cjOkUC6MByTgDbG6LHjVgrH3xvku7/l5gGLH7B66cB
         XHWQFCk3beYVmAfIPnX6gb0A1mjgqNL5gWKPQJl+MAY7FoQl7UjIni3KPxEaZqgHf7cz
         XVI7qOQpUty+hmfMZzLLLHRziwu/M0teWrUlSUJIVMp4MOjvwPCDJCUkym39+gvV5rEs
         zshsAR8ePw/rlLDS7TqG+2itc3NXBZFAb0nTskKDZYabKIgF6kdTj+zXQsEwDeicfTy8
         4Sww==
X-Forwarded-Encrypted: i=1; AL+hErH+LgG2u1GiemWjpW5kqpfKJ/jZXjSkLLgM9FhfoJ+GEambPbwbKBXDwckHFoWk3AAb4vIoVrbsTWfX6RXVADyF@lists.infradead.org
X-Gm-Message-State: APuU4Z8bdjwwvYV3/xaKT/Xwrn+LyMmqlhtIwMqBcArFAkj+hp/bOqaj
	RLkFWpTy+5KMnqwFRmm5cxUpsGvA/VFRah+xulpAAdoqHqvru5CuaJsickqrYedDZoA8zlFlchD
	HKPmsP8avp+5S7mUQyuvcNMCdylu+4sgvR2r0C0lt
X-Gm-Gg: AZFdTZdZVBFQBan3+KpLzo1vDo6AJyUCAoh0uDT0eOPMVfpvNt0kqHpk6luphrtAfxa
	vIXfZMhv/kV+tynVKQIzmoMjBmCkgnZ5l79TfVoDYt0fkKNWYmPOtPm0Sw7BJScmcpCoUMz0V5+
	WUMwPMY5V/RzHQpWysj3UswiZzqO8+nV0oL/m0VYwVyCFjIqxGErZG6OjO9WzTmKx9H+QWpLiLg
	SeXw2K+QV2TbeTEU+ocEH1xO+vnPbGDm9BdpLxfVa5VjIvrXXugMtOVkJWrNh9Pc3t0AmMxyBQ7
	zk3OSYjPk+GPahlDur17fMQ3uDMCZBEGhhI1Jml4WKa05L+JeYWzx31SYW/+wHOFvhKGL5AMi+N
	zUXZ1LLfhsDrJphXt8kaWdqY5DLGKvTdEPuSfTqiPjMK22vk2L5G7uTkCvZwsplfBdoE32cO5s8
	PTy1VaSwXzvBGOIp1qZhJwp00SWw==
X-Received: by 2002:a05:6512:3ca7:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c21a26fab2mr922211e87.12.1796029564703; Mon, 30 Nov 2026
 01:06:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-9-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-9-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 09:05:00 +0000
X-Gm-Features: Aa3M54qUB40ZHe_xbI62ZChc_Uagnw9CCD0nyRdW-bTVp1qSTG-2TNI8cKgQNfU
Message-ID: <CA+EHjTz54b-0pNe6qQ_=BCiRLmPEVpcjN4SNSfy3xPK_M6JsMw@mail.gmail.com>
Subject: Re: [PATCH v4 08/11] KVM: Allow architectures to reject memslot
 changes before invalidation
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_010607_748742_C678EFEC 
X-CRM114-Status: GOOD (  10.32  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:28 +0000, Steven Price <steven.price@arm.com> wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The next patch needs to reject changes to a realm guest_memfd memslot
> before invalidation. KVM currently invalidates the slot and calls
[...]
> Move arm64's existing pVM checks into the new hook as part of early
> validation. pVM invalidation uses no_stage2_unmap_range(), so the realm
> case motivates this hook. Keep resource preparation after invalidation,

With the Realm memslot restrictions in patch 9 being dropped in the
next version, is this hook still needed? pVM invalidation doesn't
touch stage-2, so the pVM checks could stay in
kvm_arch_prepare_memory_region().

Cheers,
/fuad

