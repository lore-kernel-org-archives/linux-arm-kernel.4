Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E07C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q6HpA21a;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bVr0TAI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=; b=Q6HpA21aDAhqOv5C3BI3TufvP9
	sDiEJWJzz+HhRnBywg1ioh/1F3SlOqv9GvLydDUl1wB0yHA8yT5ELhVOIEgSAVDyf2yg8ahrtdR28
	psu6nyj4WkyvTx8IAnLQVvgJ24fpjJbA6SSfJiYo5poi0RdJkP/1KeER0UWJ84zfUBuTQxnRn4Qvw
	z+xBu2WmNtBCSNql6QOclakjvAYuM3B4OjNsO5An0cgVTFsKun6PlZsBP7hQ7OjgK11XdAtu7KwQB
	wcFnkxgAskkUbJB0O+ngCzaf7pr52EgSdTl6PD2R/HyEYcZsN9gG1SKXqYp8sJgx/vn6pOVID0BNq
	FzrGcFcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNBn-00000009p4p-0Ity;
	Tue, 15 Dec 2026 07:43:11 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNBk-00000009p3f-0R0r
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:43:10 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a9be758734so235453f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797320586; x=1797925386; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
        b=bVr0TAI+WPi4mmoh7gVmkx3hBRwUB/+yKppjtGyQ1J2rCRi+zec5QYMZd38rRB194f
         EOycWeUNJQsbs35YmHoLiAt6Yn5GwlHYSV9tpWun1MA/iE3rGQf3TCraLEsUDJ7O0a3G
         sp1iSOa6GPBD8Vc+SlWZWAGNQ56KyFH/Xtb2OoxURRUZMNwnoMaqFGawee127cv8RBuf
         qLOZq8zAMXWwI3uIKx/TlzjoveMDfo8I9g6QnPe/usrkXE72bP5JnmkXRXg2z865JOHu
         eA5r3ZwMU57L9k7FpsRrsqlhHq5Om4rLHaAAEMjvnMwxzir1b2sS40YrSmhLxJIeoJaq
         XpOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320586; x=1797925386;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
        b=PlLbxvF6DThCD7/1s2p6b+IBboEJpRq3SPpeEMDYOFZlp8K9t1RT4hTnffXKr6qKRA
         TzH0LvWadDncTRb4ojYczDLQLQzkBWlq632zYGjn419JuET51981sz3SM52M98r+hj74
         rrm9zNmcV6Iovqkb1wG1dX2nxBF6aow2DED3Bvqch6HZoMvNKKIv+slWMOM04kae2cVt
         LP1PnqcquyF6tky1bblqapFSQpCue/FXKLTxbQ8UtGb1UGj5PUIiZZ330Y/XkXBG/cZg
         XGZvWIojJfyYWAnndOBWbSn1SdXLh6wx+IexNH0tzdBvRXBt6DPtgm0HvX8beMXbHYNg
         gSng==
X-Forwarded-Encrypted: i=1; AL+hErGhEdMLK8sHI4LsMxVKcllQMw2kYDeOrM2E9crErejbsf773cfTmbQTB41FcGeebEAvWbiToCshCg7BPnMZvlQN@lists.infradead.org
X-Gm-Message-State: AB4q+uG1ShVB3bUpqn0rhCpb5NPjEFW34NqFvKcXm4QBvsZebqzsPbqt
	gdYQi3lslcZQIRmSauL2xtJS9og8N8f+fO+LxySPxBZb0BROjuyhERKTA7DLfWYj6Z0=
X-Gm-Gg: AZFdTZe0+ZK8Ha3WThzbdJmz0SVe7dmYRhGes8408s4btU+IuYf6e0WczRQRatS5jd0
	1e2684MJCGlVlYcpuCRlzZyNDdFE3iayph+2U8ASpBEFkhfoJbouK0QkDXa9jxD676FGEp2c6qd
	rIKbvD0gm6mDQnwHyX49nc2aa1aMWEOqwEBCH14AwY9syZ5Nb71mbn0Cynp3vFsmEuhm+KmVv3y
	gEm7d/wbCIAjc12hAewsq1ktP+bJg/7FqwJfg+OF8Acyr1s1Lux6etmxZz7l2Smnbir/o7nWLnA
	/lK8F7VxdWmtJFZFz0ZPRUVhbjad/lXTI4iEjiFxuI318+sxMLeCnLNrIP2Np/6Q0uJLnc6DH42
	71efyobDDLvnZRE/srtx5OlKzh+mmQB2QPqAyAHpKB+zRPxEfC6XKKONAWB5C2G4Qy60fW/qxBp
	SkAD8GjdIQqjq8vCtNPjs8DSlKJI6ZQ7RLp6/GSNqcFBlwP5v1DuQLOXxKbYsqVVEfSgwzokzUj
	SHHVlsB7vcMHsqENDN901TXXxXVwNRK2fk8tMz3/w1Sd8Q3w5webRFW3gO3uDileTnTH7NrQIYg
	R53z/N5zF5k57R6MjaPN/g03iIu4n9fDyWlK8qLUeA==
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e924c51b39mr1992864f8f.9.1797320585565;
        Mon, 14 Dec 2026 23:43:05 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429a11sm1843318f8f.18.2026.12.14.23.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:43:05 -0800 (PST)
Date: Tue, 15 Dec 2026 10:43:01 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a
 VM without a vgic
Message-ID: <ayDvhcAkodpVRXO7@stanley.mountain>
References: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
 <86h5gfvkf6.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86h5gfvkf6.wl-maz@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_234308_167226_FD96BCC3 
X-CRM114-Status: GOOD (  25.93  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 05:31:09PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 15:05:01 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > The __vgic_v2_perform_cpuif_access() function needs to test for if
> > guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
> > tests for if you have a GICv3.
> > 
> > It's pretty hard to call this function without a GICv2.  You need a
> > GICv2 host whose GICV region isn't page aligned.  For example, a
> > 64K-page host booted with ACPI.  Then you would have to run QEMU with
> > kernel-irqchip=off.  A configuration configured this way prints a
> > warning in dmesg:
> > 
> > GICV region size/alignment is unsafe, using trapping (reduced performance)
> 
> This would appear at boot time, without even using any VMM, right?
> 

Yes.

> >
> > In that configuration u32 reads and writes to the first 4k page of
> > flash go to GICV registers.  Instruction fetches work so the firmware
> 
> What flash? What firmware? It really feels like you are assuming
> something here, but I can't tell what. Are you expecting something at
> 0, which is conveniently messing with a comparison with
> VGIC_UNDEF_ADDR?

Yeah, sorry.  If you don't create a vgic the vgic_cpu_base is at 0x0
instead of VGIC_ADDR_UNDEF.  But that's also where QEMU puts its
flash.

I *knew* that something was wrong with this setup and wanted to add a
test for if (vgic_cpu_base == 0) but that doesn't work because that's
a legal address and there is a selftest which puts the vgic's CPU
interface at 0x0.  Now I think the fix is to do what's in this patch and
also send a separate patch which does:

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..85b9347b44ff 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -54,6 +54,8 @@ void kvm_vgic_early_init(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 
 	xa_init_flags(&dist->lpi_xa, XA_FLAGS_LOCK_IRQ);
+	dist->vgic_dist_base = VGIC_ADDR_UNDEF;
+	dist->vgic_cpu_base = VGIC_ADDR_UNDEF;
 }
 
 /* CREATION */

