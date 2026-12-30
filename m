Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24D6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 03:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WQGqXHu5;
	dkim=pass (2048-bit key) header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=gtH4l5pn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=; b=WQGqXHu5+D8AHS
	FaeOnVHkpa/xm3oF3cyYajqqEk3dNSdPA+3CgZP7glIOZct7LSvYvMWFCs4rqyPRmHmERxZnoz9mK
	sixriA9lZYkw3hOE1s4I57CjmOEnE/IamQbnhd9svbUzULz11cMgHI1NnhwzNaQmh4MioPrTPoSLi
	vagUC4DJV8SBqpHfapFvbK+1BGdR15PL/xkBWBBRCzMQ2xcMfhpgUc1GZCVI/Dkp+I2zv2t0bprTX
	FhDPRznyEFhYOdfQFAJjaby65ER48F6LSk9aWot+Mt7l3S/K0DH5x6430kxrN6kc4sBPXs1yvBj9A
	2D2w1XxdmITJvvJbyTNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikcl-000000050rR-0uAi;
	Wed, 30 Dec 2026 03:45:15 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikci-000000050qw-0XQo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 03:45:13 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-952e66f8555so836635885a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 19:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chalk.ai; s=google; t=1798602310; x=1799207110; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=gtH4l5pnlQaj0Ka6sRQxmlOia3wUF6tZy+7iRjvpvUqDFWgIj8LzjzaUrgEu1JPDfq
         0wbqTpBhjEXY4UdpE2pyykFFCafiSO+esAHy5kg89U8lvufyeeP0Iw2i8btXAMg93Ym3
         gRnKpBHynOsck/28uLhC2CcH4ezT/cXGClpGRNHiwUU6yoRuZFEWs7m2CgHCyiSflI7z
         nbGXBaTh/5k/QBesjsL13Mw0RPmsWJRnXDhZwf7pXsnEG9zHO6i4HUtjN5UjZwowwzAP
         wgw48aRXWw3OnBX0oxDOAfDu8E8MaANlrU/9Z3UyTt8m92GnmBJC6TGvCfJ5rZ/2syXl
         s6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602310; x=1799207110;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=zosJ4v0mvqWgtetQ1i5PtmGrTWRKcBMql/l/bc1AnoEdZEnT4nBFz6aKwcgzkOgw7w
         J3zDAYX3qCt9go/FjjSO1inwUVTdXn1pG8VoNx+iEM+XVzUCfBAdLu3c1D6D3ULssZKE
         CLLzb4MVWzGeuwNHH26Fap76d1bpWH12d+olXEsmMVD8UxGPXv1hk/W8bfsG0uxijSr5
         h4Daj1ubKJqVyc5Lq3rFdZKI7as3n5ovvI/ufjGYHNPL3RkKyPz+abJWWb3iEmeJ6++O
         yW561QVTvb8QjF01K6uK9LQxohCzVo3izMaEv6E62HRlBEaWMaDlT043JyObf/DxgFQt
         ddyA==
X-Forwarded-Encrypted: i=1; AL+hErHnFrLaDHu/x9/dfhira1Xzw44PnPMsqJRT9YxclZGvP60glAcc8eN+LNEMB7LPzHk8kDqt3LuTItURz3dbnlXu@lists.infradead.org
X-Gm-Message-State: AB4q+uEkaTpThIo2lbziXi8X45tqVMIULUqJ+J3Vcq2iCjw5jgFfiMpE
	9WYb3SnuA3UcOxfeq02DSAElEd8NvbEGJK/NgK6NFI5TzuHy0aj6wifq52eal5KVFbQ=
X-Gm-Gg: AZFdTZcGlGIZF11G+07c8zfnTGGD2aHDejzt1VHllIXTcZ+v0EYN1USXFh2ypoAZ44e
	5QL4yot+9B4yxy8ZsHhyL3vFy2PwVYMCty3exFXtdQMLdiArro/dpMAnkLtdjs4iZD0kF2bURzm
	InJ4+suFg2FLpXGJpnH91hfxp6hrdNunjQLRKn55dWv/nN6lVFegyjWLlHUe985/gif6hS1PqNY
	NtEWbYTdXk/CQp4I8O5p/ejJyqoQuVbtAnP5ph+HZG6eWU81Pec2mTNluvEEoaq1Ot/pfu9vcGh
	DVx8uPBRtiaxRhA4RqGW0lmaxR6Ggl2+trGdmCKwmvAcyDWSFrCAPccitgRWKQgCbFNPbHr45XD
	9FOqN0LF+o5sqT+iu5cvgxSSJLhSfjkgNgr3Svz9MFBo+C1ojCCaAdO6cCc10uq6isW/tdyhUvr
	kJ+1uAdWfAe8KE3U+ydrAJoqxzHUWvJrZ5tEbrJLT6TKIBC//5zhOyElF4+KLoHiYhe2yyiESgH
	xDoalvar1yICZd+YFQkflIYwZKy1kFOnCwROMgMbveMn3tSHf1xg8BTRS5teDFJGFv41K3zdU2p
	RMBF6aGfVj9YQ19gN7rEY6bgSKfhzGcY/v/DvNxQejjDbH2AfWmw/9l8JPGZFwa1Tgfo96+Ld89
	xi9AVvNeLN07010ObXXSvvCnoftVxDLzyGiJTB+q5tO0LstP1h54WgLuK2PQ12O9o7Tw6
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr4429252185a.9.1798602310229;
        Tue, 29 Dec 2026 19:45:10 -0800 (PST)
Received: from dmitrys-MacBook-Pro-14-inch-M5-Max.tail0de09.ts.net ([2600:4041:423c:2700:ec8a:62cf:618f:c351])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm2473802385a.35.2026.12.29.19.45.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:45:09 -0800 (PST)
From: Dmitry Spikhalsky <dmitry@chalk.ai>
To: Sean Christopherson <seanjc@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Annapurve <vannapurve@google.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Yan Y Zhao <yan.y.zhao@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>
Subject: Re: [PATCH 5/5] KVM: TDX: Add sub-ioctl KVM_TDX_TERMINATE_VM
Date: Tue, 29 Dec 2026 22:44:11 -0500
Message-ID: <20261230034411.54529-1-dmitry@chalk.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <aIzu4q_7yBmCIOWK@google.com>
References: <20250729193341.621487-1-seanjc@google.com> <20250729193341.621487-6-seanjc@google.com> <b27f807e-b04f-487d-be13-74a8b0a61b42@intel.com> <aIzu4q_7yBmCIOWK@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_194512_180662_FCEBD77B 
X-CRM114-Status: GOOD (  13.82  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Aug 01, 2025, Sean Christopherson wrote:
> So I'm leaning toward keeping "KVM: Reject ioctls only if the VM is bugged, not
> simply marked dead" (with a different shortlog+changelog), but keeping vm_dead
> (and not introducing kvm_tdx.vm_terminated).
>
> Thoughts?

Is this still the plan? Adrian and Chao were both fine with it, and
patch 1 has since landed as commit 8cd280282d12 ("KVM: Never clear
KVM_REQ_VM_DEAD from a vCPU's requests"), but I couldn't find a newer
version of the KVM_TDX_TERMINATE_VM patch.

We're evaluating TDX for GPU-backed confidential VMs, and slow teardown
is a real problem for us. Two shutdowns with QEMU 10.2.1 on a 7.0-based
distro kernel:

  VM memory (cgroup peak)    time to stop
  613 GiB                    22m06s
  687 GiB                    24m20s

The replacement VM needs the same GPUs, so it has to wait until the old
QEMU process has exited. The use case is simple: the old VM is destroyed
and the new one gets fresh guest_memfds. The VMM only needs to be able
to finish its cleanup after terminating the VM.

If you have a branch, or plan to respin this, I can test it on the same
host and report teardown times with and without the ioctl.

Thanks,
Dmitry

